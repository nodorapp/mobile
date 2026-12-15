# Plan de arranque — Mobile (bootstrap)

> Para usarse en la sesión local de Claude Code, contra un repo nuevo (sugerido: `nodorapp/mobile`).
> Antes de ejecutar nada de esto, la sesión local debe leer `platform-docs/adr/0034` a `0037`
> (arquitectura, sync, billing, multi-tenancy) — son la fuente de verdad de las decisiones; este
> documento es solo la secuencia de trabajo, igual que `plan.md` lo fue para `nodorapp/api`.

**Decisión de arranque (ya tomada):** generar desde `flutter_saas_brick` (Mason), no clonar el
app de referencia. El `home`/`ExampleBloc` del brick se borra junto con el placeholder de login
en cuanto exista el feature real — no se deja como en el app viejo.

**Qué se usa del app de referencia ("Bitácora Digital v2")** — como patrón a reescribir, nunca
como código a copiar/pegar: el diseño de tablas `drift` para las 5 entidades sincronizables, el
set de triggers de la cola de sync, y la forma general de los módulos bajo `lib/features/`.
Lo que **no** se porta: RevenueCat, los headers `X-Organization-UUID`/`X-Project-UUID`, el
protocolo `202+sync_uuid`+polling, el upload multipart batched, y cualquier string de UI
hardcodeado en español.

---

## Fase 0 — Generar el proyecto

- [x] `mason make flutter_saas_brick` con `projectName`, `bundleId`, `appName` reales de Nodora;
      flavors development/staging/production con **hosts distintos de verdad** (cerrar aquí mismo
      el bug que el app viejo tenía de los 3 flavors apuntando al mismo host de staging).
- [x] `fvm use` con la versión de Flutter que el `config.json` generado fije; `make use` /
      `pub get` / build inicial en los 3 flavors, solo para confirmar que corre.
- [x] Borrar el feature `home`/`ExampleBloc` de ejemplo en cuanto el feature `auth` real exista
      (no antes, para tener algo que compile mientras se arma el router).
- [x] Repo nuevo en `nodorapp/mobile`, CI mínimo (lint + `flutter test`) desde el día uno.
- [x] **Prerequisito externo, del usuario:** crear el/los proyecto(s) de Firebase reales (consola,
      apps Android/iOS registradas, `google-services.json` / `GoogleService-Info.plist`,
      credenciales APNs). Sin esto no se puede probar auth real en Fase 1.

## Fase 1 — Auth (Firebase + exchange con el backend)

- [x] Firebase Auth SDK — decidido: **Google Sign-In únicamente** (sin email/password, sin Apple
      por ahora). `FirebaseGoogleAuthDatasource` (`google_sign_in` 7.x + `firebase_auth`) obtiene
      el ID token de Firebase tras el picker de Google.
- [x] Reemplazar `login_screen.dart` (placeholder del brick) por la pantalla real, con
      `AuthCubit`/`AuthState` (loading/success/failure) sobre `BlocConsumer`.
- [x] Cliente HTTP (`dio`) + interceptor que, tras obtener el ID token de Firebase, llama
      `POST /auth/login` y guarda el access JWT (TTL 15 min) + refresh token de sesión
      (`flutter_secure_storage`), igual que ADR-0029 describe para el backend.
- [x] `AuthNotifier` cableado a este flujo real (access+refresh token, ya no un token único);
      `TokenRefreshInterceptor` hace el refresco silencioso contra el refresh token en cualquier
      401, con reintento único y sin recursión.
- [x] Logout real: busca la sesión de este device vía `GET /auth/sessions` (por `device_id`, que
      se agregó a la respuesta en el lado backend) y la revoca con `DELETE /auth/sessions/{id}`
      antes de limpiar el estado local y cerrar sesión en Firebase/Google.

  **Pendiente para correr en un device real (fuera de este alcance, lo hace el usuario):**
  habilitar el proveedor Google en la consola de Firebase del proyecto, registrar el SHA-1, y
  registrar la app Android de `development` (`flutterfire configure`, ver comentario en
  `lib/core/firebase/firebase_environment_options.dart`) — hoy solo existe config de `production`.
  Wiring nativo de iOS (`GIDClientID`/`CFBundleURLTypes`) tampoco se hizo todavía.

## Fase 2 — Contexto de organización/proyecto (sin headers)

- [x] Confirmar que el backend ya expone `current_organization_id` en `GET /me` y lo acepta en
      `PATCH /me` (gap detectado en ADR-0037, pendiente de que la sesión de `nodorapp/api` lo
      cierre). Si todavía no está cerrado, esta fase se puede avanzar igual mockeando el campo;
      no bloquea el resto.
  - Cerrado del lado `nodorapp/api`: columna `users.current_organization_id` ya existía en el
    schema pero estaba completamente desconectada — ni `GET /me` la devolvía ni `PATCH /me` la
    aceptaba. Se hiló por las 4 capas (`organizations.UserProfile` → `ports.Repository` →
    `postgres.Repository.{FindUserProfile,UpdateUserProfile}` → `http.Handlers`), con
    `nullif($N, '')::uuid` para permitir desasignar. `go build`/`go vet`/`go test ./...` en
    verde, incluye test nuevo (`TestService_UpdateMyProfile_RoundTripsCurrentOrganizationID`).
- [x] Cubit de organización activa: al login, lee `current_organization_id` del `/me` y aterriza
      ahí; al cambiar de organización en la UI, hace `PATCH /me` (conveniencia de sesión, nunca
      para autorización — cada request sigue llevando el id explícito en el path).
  - `lib/features/organizations/` (nuevo): `ProfileRepository`/`ProfileRemoteDatasource` para
    `GET/PATCH /me`, y `ActiveOrgCubit` (`presentation/cubit/active_org_cubit.dart`). Se
    enganchó a `AuthNotifier` (reactivo, `addListener`) en vez de que `AuthCubit` lo llame
    explícitamente — mismo patrón que ya usa el redirect guard del router — así `features/auth`
    queda desacoplado de `features/organizations`. `app.dart` lo instancia una vez al arranque
    (`getIt<ActiveOrgCubit>()`, justo después de `AuthNotifier.initialize()`) para que el
    singleton exista a tiempo de ver el session-restore de hoy. `PATCH /me` del backend sigue
    exigiendo `display_name`, así que `switchActiveOrganization` reenvía el resto del perfil sin
    cambios (ADR-0037 ya asume que cambiar de organización es poco frecuente). De paso, se
    agregó el verbo `patch` a `RequestMixin` (solo tenía get/post/put/delete).
- [x] "Último proyecto activo": **solo local** (shared_preferences), no se sincroniza — decisión
      ya tomada, revisar si más adelante el uso real pide lo contrario.
  - `PreferencesService.lastActiveProjectId` (`lib/core/utils/services/preferences_service.dart`)
    — mecanismo listo para cuando Fase 5 construya la UI de proyectos; no hay todavía pantalla
    que lo consuma.
- [x] Todas las llamadas a la API van con el id de organización/proyecto en el path, nunca en
      headers custom.
  - Ya era cierto: `RequestMixin` nunca inyectó headers de organización/proyecto implícitos, y
    ninguna feature construida hasta ahora (`auth`, el nuevo `organizations`) depende de un
    "contexto activo" para autorizar — confirmado al revisar `request_mixin.dart` completo, no
    agregado por esta fase.

## Fase 3 — Base local (`drift`)

- [x] Esquema `drift` para las 5 entidades que ADR-0031 define como sincronizables offline:
      `projects`, `observations`, `documents` (solo metadata), `checklists` (+ items),
      `minutes`. Diseño informado por el del app viejo, pero revisado contra el schema real de
      Postgres (no asumir 1:1).
  - [x] migraciones `drift` desde `schemaVersion` 1 (no arrastrar la versión 10 del app viejo).
  - `lib/core/local_database/` (nuevo): 8 tablas — `LocalProjects`, `LocalObservations`,
    `LocalDocuments`, `LocalChecklists` + `LocalChecklistItems`, `LocalMinutes` +
    `LocalMinutePoints` + `LocalMinuteParticipants` — una por cada aggregate que ADR-0031 marca
    como sincronizable (checklists agrupa sus items, minutes sus points/participants).
    Columnas revisadas directamente contra `internal/migrations/*.sql` de `nodorapp/api` (no
    copiadas del app viejo a ciegas): cada fila tiene `id` (UUID generado por el cliente al
    crearla, identidad local permanente) y `serverId` (null hasta el primer sync) por
    separado — nunca se reemplaza el id local al sincronizar, siguiendo el mismo patrón
    `ClientUUID`/`ServerID` que ya usa el protocolo del backend (ADR-0003/0031). `documents`
    suma `mediaAssetId`/`localFilePath`, sin columna equivalente en Postgres — necesarios solo
    en el cliente para recordar qué archivo local falta subir vía el flujo presigned (fuera de
    scope del sync en sí, por diseño de ADR-0031).
  - **Gap real encontrado y cerrado en `nodorapp/api` al diseñar `LocalChecklistItems`**: el
    adapter de sync (`cmd/api/main.go`'s `checklistsSyncAdapter.CreateChecklist`) descartaba los
    items que el backend sí sembraba desde el template (`checklists.Service.CreateChecklist`
    devuelve `(Checklist, []ChecklistItem, error)`, pero el puerto `sync.ChecklistCreator` solo
    exponía el id del checklist) — sin esto, un checklist creado 100% offline no tenía forma de
    aprender los ids de sus items para poder rellenarlos (`FillChecklistItem`'s `item_id`, a
    diferencia de toda otra referencia de entidad en el protocolo, nunca se resuelve vía
    `ClientUUID`), a pesar de que ADR-0031 incluye explícitamente "filling/finishing items" en
    el alcance offline. Se agregó `sync.MutationResult.Items []ChecklistItemResult` para que el
    resultado de una mutación `"checklist"` devuelva los items sembrados (id, concept,
    checklist_template_item_id). `go build`/`go vet`/`go test ./...` en verde, incluye test
    nuevo cubriendo el round-trip de items.
  - Se agregaron `path_provider`/`path`/`meta` a `pubspec.yaml` (requeridos por `drift` para
    abrir el archivo SQLite vía `NativeDatabase`, ninguno estaba ya declarado). `AppDatabase` se
    registra como `@lazySingleton` en `modules.dart`. Verificado con un test de humo (insertar y
    leer una fila real contra `NativeDatabase.memory()`, luego removido — no se deja como test
    permanente porque cubrir el esquema entero no es el objetivo de esta fase, eso vendrá con
    cada feature en la Fase 5) y con `flutter build apk --flavor development --debug` real.
  - **Explícitamente diferido, no resuelto aquí**: la cache local de solo-lectura de
    `checklist_templates`/`checklist_template_items` (necesaria para que un checklist offline
    muestre el template antes de llenarlo) no es una de las 5 entidades sincronizables de
    ADR-0031 — queda para cuando la Fase 5 construya el feature real de `checklists`.

## Fase 4 — Motor de sync

- [x] Tabla de cola de mutaciones pendientes (patrón del app viejo: estados
      `pending → processing → completed | failed`), con `idempotency_key` por mutación.
  - `LocalSyncMutations` (`lib/core/local_database/local_sync_mutations_table.dart`), separada
    de las tablas de entidad — mismo split que el backend (`sync_mutations` vs. las tablas de
    aggregate). `AppDatabase.schemaVersion` subió a 2 con su migración real (`onUpgrade`).
- [x] Triggers de disparo: pull-to-refresh, ícono de sync, timer cada 30s, reconexión de red,
      post-captura de foto — igual que el app viejo.
  - `SyncEngine.triggerSync()` (`lib/core/sync/sync_engine.dart`) es el único punto de entrada;
    ya están conectados el timer de 30s y `INetworkService.onConnectivityChanged` (nuevo método,
    antes solo existía el check puntual `hasConnection`). Pull-to-refresh/ícono de
    sync/post-captura de foto quedan para cuando la Fase 5 construya esas pantallas — llamarán
    al mismo `triggerSync()`, no hace falta tocar el engine otra vez.
- [x] `push`: batch de mutaciones contra `POST /sync/push`, **síncrono** (sin `sync_uuid`+polling
      — eso se elimina del todo, el backend nuevo responde `200` con el resultado completo).
      Mapear `ClientUUID → ServerID` para mutaciones subsecuentes del mismo batch.
  - El mapeo *dentro* de un mismo batch ya lo resuelve el backend (`sync.Service.Push`'s
    `idMap`); lo que el cliente sí tiene que resolver es la referencia a un padre sincronizado
    en una sesión *anterior* (ese `idMap` no sobrevive entre requests) — `SyncEngine` reescribe
    cualquier campo del payload cuyo valor coincida con un id local propio por su `server_id`,
    justo antes de enviarlo (`_resolveReferences`).
  - **Gaps reales encontrados y cerrados en `nodorapp/api` al construir el cliente de pull**:
    `sync.Entity`/`sync.PullPage` no tenían json tags — `GET /sync/pull` en realidad serializaba
    en PascalCase (`"EntityType"`, `"NextCursor"`...), inconsistente con el resto de la API y
    silenciosamente imposible de parsear para un cliente snake_case. Se agregaron los tags y un
    test nuevo que falla si vuelve a pasar (`TestPullPage_MarshalsWithSnakeCaseFields`).
- [x] `pull`: contra `GET /sync/pull`, usando el cursor de `sync_seq` que el backend expone.
  - `PreferencesService.lastSyncCursor` (local, por-usuario, reseteado a 0 en logout).
    `SyncEngine._pull()` pagina mientras una página venga llena, persistiendo el cursor después
    de cada página (no solo al final) para no perder progreso ante un crash a mitad de paginado.
- [x] Fotos: secuencia de 2 fases por foto (pedir URL firmada → `PUT` a Spaces → confirmar),
      **no** el endpoint multipart batched de a 20 del app viejo.
  - `DocumentUploadService` (`lib/core/sync/document_upload_service.dart`): `PUT` con un `Dio`
    completamente aparte del de la app (sin interceptors — la URL firmada no debe llevar nuestro
    `Authorization`, y su firma ya fijó el `Content-Type` exacto), luego
    `POST /documents/{id}/confirm`. `SyncEngine` dispara esto automáticamente cuando el
    resultado de un mutation `"document"` trae `upload_url`.
- [x] Reparar en el diseño, no heredar, los dos defectos que `docs/report.md` del app viejo
      documentaba en su propio motor de sync: reintentos sin límite y "retry storm" cuando
      fallaba el límite de fotos por mutación.
  - `SyncEngine.maxAttempts = 5`: pasado ese límite una mutación queda `failed` para revisión
    manual, nunca reintentada sola. Backoff exponencial (tope 5 min) entre intentos — un intento
    fallido no se reintenta en el siguiente trigger inmediato, que es justo el "retry storm" que
    se pedía no heredar.
  - **Gap real encontrado y cerrado al construir `LocalChecklistItems`**: el adapter de sync del
    backend (`checklistsSyncAdapter.CreateChecklist`) descartaba los items que sí sembraba desde
    el template — sin eso, un checklist creado 100% offline no tenía forma de aprender los ids
    de sus items para poder rellenarlos (`FillChecklistItem`'s `item_id` nunca se resuelve vía
    `ClientUUID`, a diferencia de toda otra referencia del protocolo). Se agregó
    `sync.MutationResult.Items`, y `SyncEngine._reconcileChecklistItems` los guarda localmente en
    cuanto llegan.
  - **Columnas de Fase 3 corregidas**: `created_by`/`updated_at`/`root_uuid`/`mime_type`/
    `size_bytes` eran `NOT NULL` en varias tablas, pero el payload real de `pull` nunca las
    manda para una fila creada por otro miembro del equipo — se hicieron nullable (revisado
    contra el protocolo real, no asumido).
  - Verificado con 6 tests nuevos (`test/core/sync/sync_engine_test.dart`): reconciliación de
    `server_id`, backoff/tope de reintentos, resolución de referencia a un padre ya sincronizado
    en una sesión previa, upsert de un `pull`, reconciliación de items de checklist, y disparo
    del upload de un documento pendiente. `flutter analyze`/`flutter test` (10/10, incluye los 4
    de Fase 1) y `go test ./...` en verde.

## Fase 5 — Módulos de negocio (uno por uno, offline-first)

Orden sugerido (de menor a mayor dependencia entre sí):
- [x] `organizations` (listar, cambiar activa)
  - "Cambiar activa" ya existía desde la Fase 2 (`ActiveOrgCubit.switchOrganization`); lo nuevo
    de esta fase es "listar": `GET /organizations` (ya existente en el backend, sin cambios ahí)
    vía `OrganizationsRepository`/`OrganizationsRemoteDatasource`/`OrganizationsRepositoryImpl`
    nuevos, y `OrganizationsListCubit` + `OrganizationsScreen` (lista con el check de "activa",
    tap para cambiar). Entrypoint: ícono en el `AppBar` de `HomeScreen`, ruta `/organizations`.
  - Creación de organización (`POST /organizations`) queda explícitamente fuera — el checklist
    de esta fase solo pide listar y cambiar activa.
  - Verificado con 4 tests nuevos (`test/features/organizations/organizations_screen_test.dart`):
    `OrganizationsListCubit.load()` éxito/falla, y el flujo completo de la pantalla (lista +
    marca la activa + tap cambia la activa). `flutter analyze` (0 errores) y `flutter test`
    (14/14, incluye los 10 de fases previas) en verde; build APK de desarrollo verificado.
- [x] `projects` (CRUD básico, membresías dentro del techo de rol — ADR-0030)
  - **Crear es offline-first** (ADR-0031: `project` es uno de los agregados del protocolo de
    sync) — `ProjectsRepository.createProject` escribe la fila local (id generado en el
    dispositivo) y encola la mutación vía `SyncEngine.enqueue`; siempre devuelve éxito al
    instante, haya o no conexión. **Listar también es local**: `watchProjects` lee
    `LocalProjects` con `.watch()` (stream reactivo de drift), así que `ProjectsScreen` se
    actualiza sola en cuanto el motor de sync crea o hace pull de una fila, sin refresco manual
    — primer uso real de la Fase 4 por una feature. Pull-to-refresh llama a
    `SyncEngine.triggerSync()` para quien no quiera esperar el timer de 30s.
  - **Editar y eliminar son solo REST** — el protocolo de sync únicamente soporta la *creación*
    de un `project` (`internal/sync/service.go`'s `dispatch`), así que `updateProject`/
    `deleteProject` llaman `PATCH`/`DELETE /projects/{id}` directamente y requieren que el
    proyecto ya tenga `serverId` (si no, la UI oculta esas acciones). El `PATCH` del backend
    reemplaza el registro entero (no hace merge parcial) — `updateProject` reenvía
    `is_finished`/`investment_amount`/`surface_area`/`address` tal como estaban para no
    perderlos por el simple hecho de cambiar el nombre.
  - **Membresías**: listar (`GET /projects/{id}/members`) y quitar (`DELETE .../members/
    {userId}`) implementados. **"Agregar miembro" y "cambiar su rol" quedan fuera** — requieren
    poder resolver el id de un rol de sistema de proyecto (`manager`/`collaborator`/`inspector`/
    `observer`, sembrados con UUIDs que varían por entorno) y hoy no hay ningún endpoint que un
    actor con solo `project.manage_team` pueda usar para eso: `GET /organizations/{id}/roles`
    exige el permiso de organización `role.manage` y además solo devuelve roles custom, nunca
    los de sistema. Es un gap de backend real, no una omisión del cliente — queda documentado en
    el código (`project_members_screen.dart`) para decidir en una fase posterior (¿nuevo
    endpoint? ¿relajar el permiso de `listRoles`?).
  - Entrypoint: botón "Projects" en `HomeScreen` (habilitado solo con organización activa),
    rutas `/projects`, `/projects/form`, `/projects/detail`, `/projects/members`.
  - Verificado con 6 tests nuevos (`test/features/projects/projects_cubits_test.dart`):
    reactividad de `ProjectsListCubit` ante el stream del repositorio, éxito/falla de crear y
    editar, éxito/falla de eliminar, y quitar un miembro recargando la lista. `flutter analyze`
    (0 errores) y `flutter test` (20/20) en verde; build APK de desarrollo verificado. Sin
    cambios en `api/` — los endpoints ya existentes alcanzaron para todo lo que sí se construyó.
- [x] `observations`
  - **Mismo split que `projects`**: crear es offline-first (ADR-0031: `observation` es otro
    agregado del protocolo de sync) vía `ObservationsRepository.createObservation` +
    `SyncEngine.enqueue`; listar es local y reactivo (`watchObservations` sobre
    `LocalObservations.watch()`). Editar (comentario/clasificación) y ocultar ("eliminar": la
    tabla no tiene borrado real) son solo REST (`PATCH`/`DELETE /observations/{id}`, también
    full-replace) y requieren `serverId`.
  - **Gap de backend encontrado y evitado, no parcheado**: `PATCH /observations/{id}`
    (`api/internal/observations/http/handlers.go`'s `updateObservation`) ignora cualquier
    `status` del cuerpo y siempre reenvía `StatusOpen` al servicio — hoy no existe ninguna forma
    de marcar una observación como `closed` a través de esta API. Por eso el cliente no expone
    ningún control de "cerrar" en la UI (solo "ocultar", que es un campo `is_hidden` aparte);
    añadir uno habría sido una función rota.
  - **Fotos (`photo_report`)**: adjuntar foto implementado con el mismo flujo de 2 fases que
    documentos (`POST /observations/{id}/media` → `PUT` a la URL firmada → `POST
    /media/{id}/confirm`), pero solo-REST igual que editar/ocultar — no hay entidad `media` en el
    protocolo de sync, así que una observación sin `serverId` todavía no puede recibir fotos.
    Selección de imagen vía el paquete nuevo `image_picker` (cámara o galería, hoja de opciones);
    se agregaron `NSCameraUsageDescription`/`NSPhotoLibraryUsageDescription` en el `Info.plist`
    de iOS — Android no necesitó cambios de manifiesto. Al listar fotos se resuelve la URL de
    descarga (`GET /media/{id}/download-url`) de cada una ya disponible.
  - Entrypoint: botón "Observations" en `ProjectDetailScreen`, rutas `/observations`,
    `/observations/form`, `/observations/detail`, `/observations/media`.
  - Verificado con 6 tests nuevos (`test/features/observations/observations_cubits_test.dart`):
    reactividad de `ObservationsListCubit`, éxito/falla de crear y editar, éxito/falla de ocultar,
    y adjuntar una foto recargando la lista de medios. `flutter analyze` (0 errores) y
    `flutter test` (26/26) en verde; build APK de desarrollo verificado. Sin cambios en `api/`.
- [x] `checklists` (incl. templates premium → ver Fase 7, entitlements)
  - **Todo el módulo es offline-first, a diferencia de `projects`/`observations`**: el protocolo
    de sync tiene mutaciones dedicadas no solo para crear (`checklist`), sino también para
    llenar un ítem (`checklist_item_fill`) y para finalizar (`checklist_finish`) —
    `api/internal/sync/domain.go` — así que este módulo nunca necesita una ruta solo-REST.
    `ChecklistsRepository.createChecklist`/`fillChecklistItem`/`finishChecklist` escriben el
    cambio local y encolan vía `SyncEngine.enqueue`; listar checklists e ítems es local y
    reactivo (`watchChecklists`/`watchChecklistItems` sobre `.watch()` de drift).
  - **Un ítem no existe localmente hasta el primer sync**: el id de cada `ChecklistItem` es
    siempre su id real de servidor — nunca se crea con un id solo-cliente (ya implementado desde
    la Fase 4, `sync_engine.dart`'s `_reconcileChecklistItems`, confirmado releyendo su test). Por
    eso un checklist recién creado sin conexión muestra "pendiente de sincronizar" en vez de una
    lista vacía: no hay nada que llenar todavía, no porque la plantilla no tenga ítems.
  - **La selección de plantilla es la única parte que necesita conexión**: `GET /organizations/
    {id}/checklist-templates` no se cachea localmente (no hay tabla local para plantillas), así
    que iniciar un checklist nuevo requiere estar en línea; llenarlo y finalizarlo después, no.
  - **Gestión de plantillas (crear/editar/archivar/precio Stripe) queda fuera a propósito** —
    exactamente lo que el checklist de esta fase ya anticipaba ("ver Fase 7, entitlements"):
    `checklist_template.manage`, admin de plataforma para master templates, y el flujo de compra
    de plantillas premium no se tocan aquí. Como efecto secundario: el `templateResponse` del
    backend tampoco expone `is_premium`/precio en el listado, así que el picker no puede marcar
    de antemano qué plantilla master requiere compra — solo se entera si el usuario la elige y
    `POST /projects/{id}/checklists` responde 402; aceptable para este alcance, no se construyó
    ningún indicador especulativo de "premium" en la lista.
  - **"Re-ejecutar" un checklist (`POST /checklists/{id}/versions`, para una segunda inspección)
    queda fuera** — es solo-REST (no tiene mutación de sync) y no es parte del CRUD básico que
    pide esta fase.
  - Entrypoint: botón "Checklists" en `ProjectDetailScreen`, rutas `/checklists`,
    `/checklists/template-picker`, `/checklists/detail`.
  - Verificado con 7 tests nuevos (`test/features/checklists/checklists_cubits_test.dart`):
    reactividad de `ChecklistsListCubit`/`ChecklistDetailCubit`, carga y falla de plantillas,
    éxito al crear, y que llenar un ítem/finalizar reenvían los datos correctos al repositorio.
    `flutter analyze` (0 errores) y `flutter test` (33/33) en verde; build APK de desarrollo
    verificado. Sin cambios en `api/`.
- [x] `minutes`
  - **Mismo split que `projects`/`observations` (no el de `checklists`)**: el protocolo de sync
    solo tiene mutación de creación para `minute` — nada de firmar/finalizar/nueva versión
    (`api/internal/sync/domain.go` no tiene `minute_sign`/`minute_finish`) — así que crear un
    acta (tema + puntos + participantes, todo junto) es offline-first vía
    `MinutesRepository.createMinute` + `SyncEngine.enqueue`, y firmar/finalizar son solo-REST
    (`POST /minutes/{id}/sign`/`finish`), requieren `serverId`.
  - **Firmar firma a quien está autenticado, no a quien se elige** — el backend
    (`internal/minutes/service.go`'s `SignMinute`) siempre firma al llamante, nunca un
    participante elegido. Por eso la UI tiene un solo botón "Sign" (no uno por fila): al
    tocarlo, `MinuteDetailCubit.sign` resuelve el id del usuario actual vía
    `ProfileRepository.getMyProfile()` (reuso cruzado de la feature `organizations`) solo para
    actualizar la fila local correcta después de firmar con éxito.
  - **Gap de backend documentado, no parcheado**: `GET /organizations/{id}/checklist-templates`
    no aplica aquí, pero el pull de sync nunca trae puntos ni participantes de un acta — solo sus
    campos propios (`sync_engine.dart`'s `_upsertPulledMinute`). Un acta creada en *otro*
    dispositivo nunca tiene puntos/participantes localmente en este; `MinuteDetailScreen` lo dice
    explícitamente en vez de mostrar una lista vacía sin explicación. Las actas creadas en este
    dispositivo sí se ven completas y offline, que es el caso de uso real (alguien toma el acta
    en la reunión, desde su propio teléfono).
  - **Elegir participantes requiere conexión**: se eligen de `ProjectsRepository.listMembers`
    (reuso cruzado de la feature `projects`, mismo REST ya usado por la pantalla de miembros de
    proyecto), así que el botón de crear en `MinutesScreen` queda deshabilitado (con aviso) hasta
    que el proyecto tenga `serverId`.
  - **Cambio de esquema local**: `LocalMinuteParticipants` gana columnas `userEmail`/`userName`
    (schemaVersion 2 → 3, con su migración) para poder mostrar el nombre de cada participante sin
    conexión — el pull nunca las trae, así que solo se llenan al crear localmente, desde el
    miembro elegido en el picker.
  - **"Nueva versión" de un acta (corrección, `POST /minutes/{id}/versions`) queda fuera** —
    mismo motivo que la re-ejecución de checklists: es solo-REST, no CRUD básico.
  - Entrypoint: botón "Minutes" en `ProjectDetailScreen`, rutas `/minutes`, `/minutes/form`,
    `/minutes/detail`.
  - Verificado con 6 tests nuevos (`test/features/minutes/minutes_cubits_test.dart`):
    reactividad de `MinutesListCubit`, carga del picker de participantes, éxito al crear con los
    puntos/participantes correctos, combinación de streams de `MinuteDetailCubit`, que firmar
    resuelve el usuario actual, y falla al finalizar. `flutter analyze` (0 errores) y
    `flutter test` (39/39) en verde; build APK de desarrollo verificado. Sin cambios en `api/`.
- [x] `documents` (metadata + flujo de adjuntos, mismo patrón presigned que las fotos)
  - **Casi todo ya estaba armado desde Fase 3/4**: `LocalDocuments` (con `localFilePath`/
    `mediaAssetId` propios, sin columna en Postgres — existen solo para rastrear el archivo
    hasta que se suba), `SyncEngine._uploadDocument`/`_upsertPulledDocument`/
    `_reconcileServerId` para `document`, y `DocumentUploadService` (el PUT presignado +
    `POST /documents/{id}/confirm`) ya estaban completos. Esta fase solo agregó el módulo de
    feature (`DocumentsRepository`, cubits, pantallas) que faltaba por encima de ese andamiaje.
  - **Crear es offline-first igual que `projects`/`observations`**: un documento se crea con
    metadata (`title`, `category`, `mime_type`, `size_bytes`) vía `SyncEngine.enqueue`; el
    archivo elegido se copia primero a almacenamiento de la app (no al cache que el selector de
    archivos puede entregar, que el SO puede limpiar) porque puede pasar mucho tiempo antes de
    que haya conexión para subirlo. Una vez que la mutación de creación se sincroniza, el propio
    `SyncEngine` sube los bytes (el `upload_url` viene en el resultado de esa misma mutación,
    `sync.MutationResult.UploadURL`) sin que esta feature tenga que hacer ninguna llamada REST
    propia.
  - **Gap de backend confirmado y documentado, no parcheado**: `documentResponse`
    (`api/internal/observations/http/handlers.go`) nunca expone el `media_asset_id` de un
    documento, ni en la creación ni en el confirm ni al listar — así que no hay forma de llamar
    `GET /media/{mediaId}/download-url` para ver el archivo después de subido. Por eso no hay
    pantalla de detalle ni botón de "ver archivo": sería un control roto. El catálogo de permisos
    (ADR-0025) tampoco tiene `document.update`/`document.delete` — mismo tipo de gap ya
    documentado para checklists/observations, confirmado leyendo el propio comentario de
    `observations/service.go`.
  - **Nueva dependencia `file_picker`** (selector de archivo genérico — un documento puede ser
    PDF, foto, etc., a diferencia de `observations` que solo necesitaba cámara/galería) y `mime`
    (para inferir el `mime_type` del archivo elegido). `file_picker` 10.2.4 tiene un bug propio de
    Gradle (su módulo de Android fija `kotlinOptions.jvmTarget = '1.8'` sin igualar
    `compileOptions`, lo que choca contra Java 17 del resto del proyecto) — arreglado en
    `android/build.gradle` con un hook de Gradle acotado solo al subproyecto `file_picker` (no a
    todos los subproyectos: un primer intento más genérico rompió `connectivity_plus`).
  - Entrypoint: botón "Documents" en `ProjectDetailScreen`, rutas `/documents`,
    `/documents/form`.
  - Verificado con 4 tests nuevos (`test/features/documents/documents_cubits_test.dart`):
    reactividad de `DocumentsListCubit`, éxito de `DocumentFormCubit.createDocument` reenviando
    los datos correctos, falla del repositorio, y `reset`. `flutter analyze` (0 errores) y
    `flutter test` (43/43) en verde; build APK de desarrollo verificado (incluyendo el fix de
    Gradle). Sin cambios en `api/`.

## Fase 6 — Tickets de soporte

- [x] Listado + creación + mensajes, con adjuntos reusando el mismo flujo presigned
      (`owner_type='ticket_message'` del lado backend).
  - **Primer módulo totalmente REST-only del bootstrap**: `tickets` no tiene entrada en
    `api/internal/sync/domain.go`'s `EntityType*` (confirmado leyendo esa lista completa) — ni
    crear un ticket, ni un mensaje, ni un adjunto pasa por `SyncEngine`. Es el límite del propio
    alcance de ADR-0031 (el comentario de `tickets.Service` dice que el módulo es anterior a
    cualquier ADR de soporte), no un recorte de esta fase: por eso no hay tabla Drift ni
    repositorio offline-first para esta feature — todo exige conexión, a diferencia de Fase 5
    entera.
  - **Alcance de organización, no de proyecto**: a diferencia de `observations`/`checklists`/
    `minutes`/`documents` (todas bajo un `Project`), los tickets cuelgan de una organización
    (`POST /organizations/{id}/tickets`), así que el entrypoint vive en `HomeScreen` junto al
    botón de "Projects", reusando `ActiveOrgCubit` para el `organizationId` en vez de pasar un
    `Project`.
  - **Los adjuntos de un mensaje sí se pueden ver** (a diferencia del gap de `documents`):
    `GET /ticket-messages/{messageId}/media` expone el `id` de cada adjunto, así que
    `GET /ticket-media/{mediaId}/download-url` sí funciona — confirmado leyendo
    `attachmentResponse` en `api/internal/tickets/http/handlers.go`. No hay un solo endpoint para
    "todos los adjuntos del ticket"; solo por mensaje, así que `TicketDetailCubit.load` pide los
    adjuntos de cada mensaje por separado tras cargar la lista de mensajes.
  - **Un mensaje debe existir antes de poder adjuntarle algo** (mismo patrón que
    `RequestObservationMediaUpload`): el flujo de la pantalla de detalle es enviar el texto
    primero, y solo entonces aparece el botón de adjuntar en esa fila. Fotos vía `image_picker`
    (cámara/galería), mismo widget que `observations`, no `file_picker`.
  - Entrypoint: botón "Support tickets" en `HomeScreen`, rutas `/tickets`, `/tickets/detail`.
  - Verificado con 7 tests nuevos (`test/features/tickets/tickets_cubits_test.dart`):
    `TicketsListCubit` carga y falla, `TicketFormCubit.createTicket` llega a éxito con el ticket
    creado, `TicketDetailCubit.load` reparte una consulta de adjuntos por mensaje, `sendMessage`
    recarga el hilo al tener éxito, `attachMedia` reenvía el id del mensaje correcto y refresca
    solo esa fila, y `closeTicket` propaga una falla del repositorio. `flutter analyze`
    (0 errores) y `flutter test` (50/50) en verde; build APK de desarrollo verificado. Sin
    cambios en `api/`.

## Fase 7 — Billing (sin RevenueCat)

- [x] `BillingCubit` de solo lectura contra las entitlements del backend (`CheckEntitlement`).
  - **Gap de backend confirmado**: `billing.Service.CheckEntitlement` (uso vs. límite, "¿puede
    esta organización hacer una X más?") **no tiene ninguna ruta HTTP** — confirmado leyendo
    entero el `Register` de `api/internal/billing/http/handlers.go`: solo existen
    `GET /plans` y `GET /organizations/{id}/subscription`. Por eso `BillingCubit` no puede
    mostrar un "usados N de M" en vivo — muestra los límites *configurados* del plan actual
    (cruzando `subscription.plan_id` contra `GET /plans`), no el consumo real. Documentado en el
    propio doc comment de `BillingRepository`, no se intentó adivinar ni mockear ese dato.
  - **Reutilización cruzada de módulos**: `BillingCubit` depende de `OrganizationsRepository` y
    `ProfileRepository` (mismo patrón que `MinuteParticipantPickerCubit` → `ProjectsRepository`),
    mantenido fuera de `BillingRepository` para no romper su propia abstracción.
- [x] Botón de upgrade solo visible para `owner` (no `admin`) — refleja el permiso
      `billing.manage` del backend.
  - **Se agregó `OrganizationsRepository.listMembers`** (`GET /organizations/{id}/members`, no
    existía antes) — cada fila ya trae `is_owner` (`memberResponse.IsOwner`, calculado en el
    backend como `role_id == rol 'owner'` de la organización), que es exactamente a quién está
    reservado `billing.manage` (confirmado en el seed de
    `00001_initial_schema.sql`: "admin: everything except billing.manage and role.manage"). Se
    usó ese flag tal cual en vez de duplicar la decisión de RBAC comparando nombres de rol a mano.
- [x] Redención de checkout link (ADR-0033) abriendo un tab de navegador embebido
      (Custom Tabs / SFSafariViewController), no un SDK de pagos nativo.
  - Nueva dependencia `url_launcher`, con `LaunchMode.inAppBrowserView` (Custom Tabs en Android,
    `SFSafariViewController` en iOS de fábrica en ese plugin, sin necesitar un paquete aparte).
    El flujo completo: `POST /organizations/{id}/billing/checkout-link` (solo-owner) devuelve la
    URL de redención propia del backend (no la de Stripe directamente), que es la que se abre en
    el tab embebido — esa URL hace un 302 a la sesión real de Stripe Checkout del lado del
    servidor.
- [x] Gating de templates de checklist premium contra el estado de compra, reflejando
      `checklists.Service.CreateChecklist` del backend.
  - **Cierra un hueco que había quedado abierto desde Fase 5, parte 4**: crear un checklist es
    offline-first, así que el 402 de `ErrTemplateNotPurchased` nunca llega como respuesta HTTP
    directa — solo aparece después, como `error_message` en la fila `LocalSyncMutations` de esa
    mutación una vez que `SyncEngine` agota sus reintentos. Hasta esta fase no había ningún lugar
    donde esa falla se mostrara. Se agregó
    `ChecklistsRepository.watchChecklistSyncFailure` (consulta reactiva a `LocalSyncMutations`
    por `clientUuid`) y un `ChecklistSyncStatusCubit` nuevo: cuando un checklist sin `serverId`
    tiene una mutación `failed`, `ChecklistDetailScreen` muestra el mensaje de error en vez del
    aviso genérico de "pendiente de sincronizar", con un botón "Ver planes" hacia `BillingScreen`
    (para lo cual `ChecklistDetailScreen` ahora recibe `ChecklistDetailArgs{checklist,
    organizationId}` en vez de solo el checklist, vía `extra` de go_router).
  - Entrypoint: botón "Billing" en `HomeScreen` junto a "Support tickets", ruta `/billing`.
  - Verificado con 6 tests nuevos (`test/features/billing/billing_cubits_test.dart`):
    `BillingCubit` calcula bien plan actual/`isOwner` (con y sin coincidencia en la lista de
    miembros) y propaga una falla de suscripción; `CheckoutCubit` reenvía plan/ciclo y llega a
    éxito o falla. Más 1 test nuevo en `checklists_cubits_test.dart` para
    `ChecklistSyncStatusCubit`. `flutter analyze` (0 errores) y `flutter test` (56/56) en verde;
    build APK de desarrollo verificado. Sin cambios en `api/`.

## Fase 8 — Pulido y verificación

- [x] `l10n` completo en ambos idiomas desde el día uno (no repetir el bug del app viejo de
      strings hardcodeados en español pese a tener `en.arb`).
  - Auditoría completa: `en.arb`/`es.arb`/`pt.arb` tienen exactamente las mismas 127 claves (sin
    faltantes cruzados, verificado programáticamente comparando los tres sets de claves). Barrido
    de todo `lib/` buscando `Text('...')`/`Text("...")` fuera de `context.l10n.*`: solo aparecían
    casos legítimos (el nombre de marca "Nodorap", un em dash de placeholder, interpolaciones de
    datos del propio backend) salvo uno real — `_ErrorScreen` (pantalla 404 del router) tenía
    "Page not found" y "404 – route not found" hardcodeados en inglés sin pasar por `l10n` en
    absoluto. Corregido con dos claves nuevas (`routeNotFoundTitle`/`routeNotFoundMessage`) en
    los tres idiomas. Un segundo barrido buscando acentos/ñ directamente en `.dart` (el patrón
    exacto del bug del app viejo: texto en español cableado en el widget en vez de en el
    recurso) no encontró ningún caso — los únicos matches eran comentarios `///` en inglés que
    casualmente citan frases en español del propio `docs/report.md` ("reintentos sin límite").
- [x] Tests: al menos un test de widget/bloc por feature nuevo (el brick ya trae 3 smoke tests
      de referencia); tests de integración del motor de sync contra un backend de verdad en
      modo dev (igual que el backend probó contra Postgres/Redis/Stripe reales, no solo mocks).
  - Cobertura por feature confirmada: cada carpeta de `lib/features/` tiene su propio
    `test/features/<feature>/*_test.dart` excepto `auth` y `home`, cubiertas por los 3 smoke
    tests del propio brick en `test/widget_test.dart` (login con Google, spinner de login,
    sign-out) — ninguna feature quedó sin al menos un test.
  - **Test de integración real agregado** (`test/integration/sync_engine_integration_test.dart`):
    usa el `SyncEngine` real (no un doble de prueba) contra un backend real corriendo en modo dev
    (`docker compose up` de Postgres/Redis + `go run ./cmd/api`, que ya estaban arriba al
    escribir esto) — crea una organización real vía `POST /organizations`, encola una mutación
    de `project` real, llama `triggerSync()` de verdad contra `POST /sync/push`, y verifica que
    la fila local recibe un `serverId` real; un segundo caso simula un segundo dispositivo
    haciendo pull de lo que el primero empujó. Confirmado que compila y se salta limpiamente sin
    la credencial (56/56 tests siguen en verde, con estos 2 como skip, no fail).
  - **No se pudo correr contra el backend de verdad en esta sesión**: necesita un ID token real
    de Firebase para `POST /auth/login`, y el método usado por `api/cmd/devtools/testlogin`
    (email/password contra la Identity Toolkit REST API) devuelve `OPERATION_NOT_ALLOWED` — ese
    proveedor está deshabilitado en el proyecto de Firebase. Al preguntarle al usuario, confirmó
    que la autenticación va a seguir siendo solo Google por ahora, así que habilitar
    email/password solo para este test no es el camino correcto. Minting headless de un token
    real sin ese proveedor requeriría un devtool nuevo basado en el Admin SDK de Firebase
    (`CreateCustomToken` + `signInWithCustomToken`, que funciona sin importar qué proveedores de
    sign-in estén habilitados) — no se construyó, queda fuera de este bootstrap. El test queda
    listo y verificado (compila, se salta correctamente), documentado con instrucciones exactas
    de cómo correrlo en el día que exista ese devtool o un token obtenido manualmente.
- [ ] Smoke test manual end-to-end: login → crear proyecto → trabajar offline → reconectar →
      confirmar sync → verificar en el backend real.
  - **Pendiente de ejecución manual por el usuario** — por su propia naturaleza (login real con
    una cuenta de Google real, en un dispositivo o emulador real) no es algo que se pueda marcar
    como hecho desde este entorno. Pasos sugeridos: 1) `cd api && docker compose up -d && make
    migrate-up && make run`; 2) correr `fvm flutter run --flavor development -t
    lib/main_development.dart` en un emulador/dispositivo; 3) iniciar sesión con Google; 4) crear
    un proyecto; 5) activar modo avión y seguir trabajando (checklist, observación, etc.); 6)
    desactivar modo avión y confirmar que `SyncEngine` sincroniza solo; 7) verificar en Postgres
    (`psql $DATABASE_URL` o un cliente de DB) que el proyecto y sus hijos existen con los datos
    correctos.

## Diferido (explícitamente fuera de este bootstrap)

- Push notifications
- Cliente web (Astro+React) — decisión ya tomada de empezar por mobile; web queda para después
- CI/CD de releases a stores (TestFlight/Play Internal) — solo lint+test por ahora
- Sign-in con Apple (se decidió Google únicamente para Fase 1; Apple queda abierto para después)
- Wiring nativo de iOS para Google Sign-In (`GIDClientID`/`CFBundleURLTypes`) — Fase 1 se hizo
  con foco en Android/`development`
- Herramientas de admin de plataforma dentro de la app mobile (si existieran, serían un cliente
  aparte)
