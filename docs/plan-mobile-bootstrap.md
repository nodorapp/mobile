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

- [ ] Tabla de cola de mutaciones pendientes (patrón del app viejo: estados
      `pending → processing → completed | failed`), con `idempotency_key` por mutación.
- [ ] Triggers de disparo: pull-to-refresh, ícono de sync, timer cada 30s, reconexión de red,
      post-captura de foto — igual que el app viejo.
- [ ] `push`: batch de mutaciones contra `POST /sync/push`, **síncrono** (sin `sync_uuid`+polling
      — eso se elimina del todo, el backend nuevo responde `200` con el resultado completo).
      Mapear `ClientUUID → ServerID` para mutaciones subsecuentes del mismo batch.
- [ ] `pull`: contra `GET /sync/pull`, usando el cursor de `sync_seq` que el backend expone.
- [ ] Fotos: secuencia de 2 fases por foto (pedir URL firmada → `PUT` a Spaces → confirmar),
      **no** el endpoint multipart batched de a 20 del app viejo.
- [ ] Reparar en el diseño, no heredar, los dos defectos que `docs/report.md` del app viejo
      documentaba en su propio motor de sync: reintentos sin límite y "retry storm" cuando
      fallaba el límite de fotos por mutación.

## Fase 5 — Módulos de negocio (uno por uno, offline-first)

Orden sugerido (de menor a mayor dependencia entre sí):
- [ ] `organizations` (listar, cambiar activa)
- [ ] `projects` (CRUD básico, membresías dentro del techo de rol — ADR-0030)
- [ ] `observations`
- [ ] `checklists` (incl. templates premium → ver Fase 7, entitlements)
- [ ] `minutes`
- [ ] `documents` (metadata + flujo de adjuntos, mismo patrón presigned que las fotos)

## Fase 6 — Tickets de soporte

- [ ] Listado + creación + mensajes, con adjuntos reusando el mismo flujo presigned
      (`owner_type='ticket_message'` del lado backend).

## Fase 7 — Billing (sin RevenueCat)

- [ ] `BillingCubit` de solo lectura contra las entitlements del backend (`CheckEntitlement`).
- [ ] Botón de upgrade solo visible para `owner` (no `admin`) — refleja el permiso
      `billing.manage` del backend.
- [ ] Redención de checkout link (ADR-0033) abriendo un tab de navegador embebido
      (Custom Tabs / SFSafariViewController), no un SDK de pagos nativo.
- [ ] Gating de templates de checklist premium contra el estado de compra, reflejando
      `checklists.Service.CreateChecklist` del backend.

## Fase 8 — Pulido y verificación

- [ ] `l10n` completo en ambos idiomas desde el día uno (no repetir el bug del app viejo de
      strings hardcodeados en español pese a tener `en.arb`).
- [ ] Tests: al menos un test de widget/bloc por feature nuevo (el brick ya trae 3 smoke tests
      de referencia); tests de integración del motor de sync contra un backend de verdad en
      modo dev (igual que el backend probó contra Postgres/Redis/Stripe reales, no solo mocks).
- [ ] Smoke test manual end-to-end: login → crear proyecto → trabajar offline → reconectar →
      confirmar sync → verificar en el backend real.

## Diferido (explícitamente fuera de este bootstrap)

- Push notifications
- Cliente web (Astro+React) — decisión ya tomada de empezar por mobile; web queda para después
- CI/CD de releases a stores (TestFlight/Play Internal) — solo lint+test por ahora
- Sign-in con Apple (se decidió Google únicamente para Fase 1; Apple queda abierto para después)
- Wiring nativo de iOS para Google Sign-In (`GIDClientID`/`CFBundleURLTypes`) — Fase 1 se hizo
  con foco en Android/`development`
- Herramientas de admin de plataforma dentro de la app mobile (si existieran, serían un cliente
  aparte)
