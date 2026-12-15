# Bitácora Digital v2 — Guía de Setup

Documento para reproducir el entorno de desarrollo desde cero. Cubre decisiones no estándar que no son obvias desde el código.

---

## Índice

1. [Prerequisitos](#1-prerequisitos)
2. [Flavors (entornos)](#2-flavors-entornos)
3. [Gradle — por qué está así](#3-gradle--por-qué-está-así)
4. [Firebase — setup multi-proyecto](#4-firebase--setup-multi-proyecto)
5. [Signing key (certificado Android)](#5-signing-key-certificado-android)
6. [Localización (l10n)](#6-localización-l10n)
7. [Generación de código](#7-generación-de-código)
8. [Archivos que NO van a git](#8-archivos-que-no-van-a-git)

---

## 1. Prerequisitos

```bash
# FVM (Flutter Version Manager)
dart pub global activate fvm
fvm install        # lee la versión de .fvm/fvm_config.json
fvm use            # activa la versión en este proyecto

# FlutterFire CLI
dart pub global activate flutterfire_cli

# Firebase CLI (necesario para flutterfire)
npm install -g firebase-tools
firebase login
```

---

## 2. Flavors (entornos)

El proyecto tiene 3 flavors definidos en `android/app/build.gradle`:

| Flavor | Application ID | Nombre en UI | Firebase |
|--------|---------------|--------------|----------|
| `development` | `com.bitacora.digital.dev` | [DEV] Bitácora Digital | Proyecto staging |
| `staging` | `com.bitacora.digital.stg` | [STG] Bitácora Digital | Proyecto staging |
| `production` | `com.bitacora.digital` | Bitácora Digital | Proyecto producción |

Dev y staging comparten el mismo proyecto Firebase para no mantener tres proyectos. Dev usa el suffix `.dev` en el Application ID, por lo que necesita su propio `google-services.json` con ese package name registrado en Firebase.

**Comandos de run por flavor:**

```bash
# VS Code: usa los launch.json en .vscode/
# Terminal:
flutter run --flavor development -t lib/main_development.dart
flutter run --flavor staging     -t lib/main_staging.dart
flutter run --flavor production  -t lib/main_production.dart
```

---

## 3. Gradle — por qué está así

### El problema que existía

Flutter < 3.19 usaba este patrón en `settings.gradle`:
```groovy
// ❌ Forma vieja — AGP 8+ la rompe
apply from: "${flutterSdkPath}/packages/flutter_tools/gradle/app_plugin_loader.gradle"
```

AGP 8+ exige declaración de plugins con el bloque `plugins {}`. La línea `apply from:` con `app_plugin_loader.gradle` ya no funciona.

### La solución aplicada

`settings.gradle` ahora usa el bloque declarativo:
```groovy
plugins {
    id "dev.flutter.flutter-plugin-loader" version "1.0.0"  // reemplaza app_plugin_loader.gradle
    id "com.android.application" version "8.9.1" apply false
    id ("org.jetbrains.kotlin.android") version "2.1.21" apply false
    id "com.google.gms.google-services" version "4.4.2" apply false
    id "com.google.firebase.crashlytics" version "3.0.2" apply false
}
```

Los módulos (`app/build.gradle`) aplican los plugins sin versión:
```groovy
plugins {
    id "com.android.application"   // versión ya declarada en settings.gradle
    id "com.google.gms.google-services"
    ...
}
```

### Cadena de versiones compatibles

Estas versiones deben mantenerse compatibles entre sí:

| Componente | Versión | Archivo |
|-----------|---------|---------|
| Gradle | 8.9 | `gradle/wrapper/gradle-wrapper.properties` |
| AGP (Android Gradle Plugin) | 8.9.1 | `settings.gradle` |
| Kotlin | 2.1.21 | `settings.gradle` + `build.gradle` |
| Google Services plugin | 4.4.2 | `settings.gradle` |
| Crashlytics plugin | 3.0.2 | `settings.gradle` |
| compileSdkVersion | 35 | `app/build.gradle` |
| ndkVersion | 27.0.12077973 | `app/build.gradle` |
| minSdkVersion | 23 | `app/build.gradle` |

### Por qué Java 11 en lugar de 1.8

Java 1.8 era el mínimo histórico. AGP 8+ y Kotlin 2.x requieren Java 11. Drift también usa APIs de Java 8 (`java.time`) que en Android < 26 requieren **desugaring**:

```groovy
compileOptions {
    coreLibraryDesugaringEnabled true  // permite java.time en Android 23+
    sourceCompatibility JavaVersion.VERSION_11
    targetCompatibility JavaVersion.VERSION_11
}
dependencies {
    coreLibraryDesugaring 'com.android.tools:desugar_jdk_libs:2.1.4'
}
```

Eso es el bytecode objetivo de la app. Gradle en sí (el wrapper, `gradle-wrapper.properties`) corre sobre su
propia JVM y exige una versión más nueva para ejecutarse — Gradle 9.x requiere **JDK 17+** para correr,
aparte de que la app compile a Java 11.

### JDK por máquina — nunca lo fijes en `android/gradle.properties`

`android/gradle.properties` se commitea y lo comparten mac y Windows: **nunca** le pongas
`org.gradle.java.home` con una ruta absoluta (un path de macOS como
`/Library/Java/JavaVirtualMachines/...` rompe el build en Windows, y viceversa — así se rompió una vez).

En su lugar, cada desarrollador instala un JDK 17 (recomendado: [Eclipse Temurin
17](https://adoptium.net/)) y expone `JAVA_HOME` apuntando a él, en su propia máquina:

- **macOS/Linux** (`~/.zshrc` o `~/.bashrc`):
  ```sh
  export JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home
  ```
- **Windows** (PowerShell, una vez, persiste entre sesiones):
  ```powershell
  setx JAVA_HOME "C:\Program Files\Eclipse Adoptium\jdk-17.0.6.10-hotspot"
  ```

Gradle usa `JAVA_HOME` automáticamente si `org.gradle.java.home` no está seteado en ningún
`gradle.properties` — ni falta tocar ningún archivo del repo por SO. Si de verdad necesitas fijar un
JDK distinto del de `JAVA_HOME` solo en tu máquina, hazlo en tu `gradle.properties` **de usuario**
(`~/.gradle/gradle.properties` en mac/Linux, `%USERPROFILE%\.gradle\gradle.properties` en Windows),
nunca en el del proyecto.

### Por qué minSdk 23

- `flutter_secure_storage` requiere mínimo API 18
- `drift` con desugaring funciona desde API 16
- `firebase_messaging` recomienda mínimo API 21
- API 23 (Android 6.0) cubre el 99%+ de dispositivos activos y elimina edge cases de permisos

---

## 4. Firebase — setup multi-proyecto

### Proyectos Firebase

| Proyecto | Project ID | Uso |
|---------|-----------|-----|
| Staging | `bitacora-stg` (verificar en consola) | flavors `development` y `staging` |
| Producción | `bitacora-digital-b0f73` | flavor `production` |

### Estructura de archivos por flavor

```
android/app/src/
  development/
    google-services.json    ← staging Firebase, package: com.bitacora.digital.dev
  staging/
    google-services.json    ← staging Firebase, package: com.bitacora.digital.stg
  production/
    google-services.json    ← prod Firebase, package: com.bitacora.digital  ✅ ya existe
```

El plugin `com.google.gms.google-services` detecta el flavor activo y usa el archivo del directorio correspondiente. **No debe existir** `android/app/google-services.json` (raíz) — si existe, tiene precedencia y rompe el sistema de flavors.

### Dart: firebase_options por entorno

```
lib/core/firebase/
  firebase_options_staging.dart     ← generado por flutterfire
  firebase_options_production.dart  ← generado por flutterfire
```

### Comandos para (re)generar

Ejecutar desde la raíz del proyecto. Los archivos generados deben moverse/especificarse con `--out` y `--android-out`:

```bash
# 1. Producción
# flutterfire configure --project=nodorap-a1b67  --out=lib/core/firebase/firebase_options_production.dart --android-package-name=com.nodorap.app  --android-out=android/app/src/production/google-services.json  --ios-bundle-id=com.nodorap.app --platforms=android,ios
flutterfire configure \
  --project=bitacora-digital-b0f73 \
  --out=lib/core/firebase/firebase_options_production.dart \
  --android-package-name=com.bitacora.digital \
  --android-out=android/app/src/production/google-services.json \
  --ios-bundle-id=com.supervisionobras.bitacora \
  --platforms=android,ios

# 2. Staging (flavor staging)
flutterfire configure \
  --project=bitacora-stg \
  --out=lib/core/firebase/firebase_options_staging.dart \
  --android-package-name=com.bitacora.digital.stg \
  --android-out=android/app/src/staging/google-services.json \
  --ios-bundle-id=com.bitacora.digital.stg \
  --platforms=android,ios

# 3. Development (mismo proyecto que staging, distinto package name)
#    Primero registrar com.bitacora.digital.dev en Firebase Console → staging project
#    Luego ejecutar (sobreescribe solo el json de Android, no el dart):
flutterfire configure \
  --project=bitacora-stg \
  --out=lib/core/firebase/firebase_options_staging.dart \
  --android-package-name=com.bitacora.digital.dev \
  --android-out=android/app/src/development/google-services.json \
  --ios-bundle-id=com.bitacora.digital.dev \
  --platforms=android,ios
```

> **Importante:** después de ejecutar `flutterfire configure`, verificar que NO existe `android/app/google-services.json`. Si se generó ahí por error, moverlo al directorio de flavor correspondiente y borrar el de raíz.

### Uso en código (main por flavor)

```dart
// main_production.dart
await Firebase.initializeApp(
  options: FirebaseOptionProduction.currentPlatform,
);

// main_development.dart y main_staging.dart
await Firebase.initializeApp(
  options: FirebaseOptionsStaging.currentPlatform,
);
```

### Por qué NO usar el comando simple `flutterfire configure`

```bash
# ❌ Esto genera android/app/google-services.json en raíz
#    y lib/firebase_options.dart con un solo proyecto
#    Rompe el sistema de flavors
flutterfire configure --project=bitacora-digital-b0f73
```

---

## 5. Signing key (certificado Android)

### Generar un nuevo keystore

```bash
# Ejecutar desde la raíz del proyecto
keytool -genkey -v \
  -keystore android/cert/bitacora-v2.jks \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -alias bitacora

# Completar los datos que pide (nombre, organización, país, etc.)
# Guardar la contraseña en un gestor de contraseñas
```

El archivo `.jks` va en `android/cert/` y está cubierto por `.gitignore` (`**/*.jks`).

### Crear `android/key.properties`

```properties
keyAlias=bitacora
keyPassword=<contraseña del alias>
storeFile=../bitacora-v2.jks
storePassword=<contraseña del keystore>
```

`storeFile` es relativo a `android/app/build.gradle`, por eso `../` apunta a `android/`.

Este archivo está cubierto por `.gitignore` (`key.properties`).

### Registrar el nuevo certificado

El SHA-1 del certificado nuevo debe agregarse en:
- **Firebase Console** → cada proyecto → configuración de la app Android
- **Google Cloud Console** → APIs & Services → Credentials (para OAuth/Sign in with Google)

Para obtener el SHA-1:
```bash
keytool -list -v \
  -keystore android/cert/bitacora-v2.jks \
  -alias bitacora
```

### Release build mientras no hay key.properties

Para debug en dispositivo físico (`flutter run`) no se necesita signing — usa el debug keystore automáticamente. El signing de release solo afecta a `buildType release`.

---

## 6. Localización (l10n)

### Por qué `flutter: generate: true` en pubspec.yaml

Flutter genera los archivos de localización (`AppLocalizations`) a partir de los `.arb` en `lib/core/l10n/arb/`. El flag `generate: true` activa este proceso automáticamente en cada build.

Sin este flag, el import `AppLocalizations.of(context)` falla en runtime aunque los archivos `.arb` existan.

### Por qué se eliminó `synthetic-package: false` de l10n.yaml

`synthetic-package` fue deprecado en Flutter 3.x. Su presencia genera un warning que bloquea el build. El comportamiento que controlaba (generar en un directorio explícito en lugar de en un package sintético) ahora se controla con `output-dir`, que ya está configurado.

### Estructura

```
lib/core/l10n/
  arb/
    en.arb    ← fuente de strings en inglés (template)
    es.arb    ← strings en español
  gen_l10n/   ← GENERADO, no editar manualmente
    app_localizations.dart
    app_localizations_en.dart
    app_localizations_es.dart
```

---

## 7. Generación de código

Este proyecto usa `build_runner` para generar código de Drift (ORM), Freezed (data classes), json_serializable e injectable (DI).

```bash
# Generar una vez
dart run build_runner build --delete-conflicting-outputs

# Modo watch (regenera al guardar)
dart run build_runner watch --delete-conflicting-outputs
```

Los archivos generados (`*.g.dart`, `*.freezed.dart`) **sí van a git** para que el CI no necesite correr `build_runner`.

Cuando cambies cualquiera de estos, hay que regenerar:
- Tablas de Drift (`*_table.dart`)
- DAOs de Drift (`*_dao.dart`) 
- Clases anotadas con `@freezed`
- Clases anotadas con `@JsonSerializable`
- Clases anotadas con `@injectable` / `@lazySingleton`

---

## 8. Archivos que NO van a git

Cubiertos por `.gitignore`:

| Archivo | Por qué |
|---------|---------|
| `android/key.properties` | Credenciales de signing |
| `android/bitacora-v2.jks` | Keystore privado |
| `android/local.properties` | Generado por Flutter/Android Studio con rutas locales |
| `**/google-services.json` | **Opcional** — si el repo es público, agregar al .gitignore. Si es privado, es aceptable commitearlos (no son secretos per se, la seguridad real está en Firebase Security Rules) |
| `lib/core/firebase/firebase_options_*.dart` | **Opcional** — mismo criterio que google-services.json |

Para repositorios privados, es común commitear `google-services.json` y `firebase_options.dart` ya que son necesarios para CI/CD. Para repos públicos, excluirlos y agregarlos como secrets en el pipeline.