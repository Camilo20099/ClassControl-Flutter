# Guía Completa de Deployment - ClassControl Flutter

Esta guía está diseñada para personas **sin experiencia previa en Flutter**. Te llevará paso a paso desde la instalación hasta la publicación de la aplicación en Google Play Store y App Store.

---

## Índice

1. [Requisitos previos y descarga de Flutter SDK](#1-requisitos-previos-y-descarga-de-flutter-sdk)
2. [Instalación de Flutter](#2-instalación-de-flutter)
   - [Windows](#21-instalación-en-windows)
   - [macOS](#22-instalación-en-macos)
   - [Linux](#23-instalación-en-linux)
3. [Configuración de Android Studio y Android SDK](#3-configuración-de-android-studio-y-android-sdk)
4. [Configuración de Xcode (solo macOS)](#4-configuración-de-xcode-solo-macos)
5. [Configuración de la conexión a la base de datos / Backend API](#5-configuración-de-la-conexión-a-la-base-de-datos--backend-api)
6. [Ejecutar la app en modo desarrollo](#6-ejecutar-la-app-en-modo-desarrollo)
7. [Compilar APK para Android](#7-compilar-apk-para-android)
8. [Compilar AAB para Google Play Store](#8-compilar-aab-para-google-play-store)
9. [Compilar para iOS y preparar para App Store](#9-compilar-para-ios-y-preparar-para-app-store)
10. [Configuración de firma de aplicaciones](#10-configuración-de-firma-de-aplicaciones)
11. [Solución de problemas comunes](#11-solución-de-problemas-comunes)

---

## 1. Requisitos previos y descarga de Flutter SDK

### 1.1 Hardware mínimo recomendado

| Recurso | Mínimo | Recomendado |
|--------|--------|-------------|
| RAM    | 8 GB   | 16 GB o más |
| Disco  | 10 GB libres | 30 GB o más |
| CPU    | x86_64 / Apple Silicon | Multi-core moderno |
| SO     | Windows 10+, macOS 11+, Ubuntu 20.04+ | Última versión estable |

### 1.2 Software previo

- **Git** instalado: https://git-scm.com/downloads
- **Editor de código**: Visual Studio Code (recomendado) o Android Studio.
- **Conexión a internet estable** (Flutter descarga dependencias en cada build).
- En Windows: PowerShell 5+ habilitado.
- En macOS: tener instaladas las **Command Line Tools** (`xcode-select --install`).
- En Linux: paquetes `curl`, `unzip`, `xz-utils`, `libglu1-mesa`.

### 1.3 Descarga del SDK

Página oficial: **https://docs.flutter.dev/get-started/install**

Elige tu sistema operativo y descarga el ZIP/tar más reciente (canal **stable**). Esta guía asume **Flutter 3.22+ / Dart 3.4+**.

---

## 2. Instalación de Flutter

### 2.1 Instalación en Windows

1. Descarga el archivo `flutter_windows_<versión>-stable.zip` desde la web oficial.
2. Crea la carpeta `C:\src` (no uses rutas con espacios ni `Program Files`).
3. Descomprime el ZIP dentro de `C:\src`. Quedará `C:\src\flutter`.
4. Añade Flutter al **PATH**:
   - Pulsa `Win` → escribe *"Editar las variables de entorno del sistema"*.
   - Variables de entorno → `Path` (en usuario) → **Nuevo** → `C:\src\flutter\bin`.
   - Acepta y **reinicia** PowerShell.
5. Verifica:
   ```powershell
   flutter --version
   flutter doctor
   ```
6. `flutter doctor` te mostrará en rojo lo que falta (Android Studio, licencias, etc.). Lo resolveremos en la sección 3.

### 2.2 Instalación en macOS

1. Descarga `flutter_macos_<versión>-stable.zip` (Intel) o `flutter_macos_arm64_<versión>-stable.zip` (Apple Silicon).
2. Mueve el contenido a `~/development/flutter`:
   ```bash
   mkdir -p ~/development
   cd ~/development
   unzip ~/Downloads/flutter_macos_*-stable.zip
   ```
3. Añade Flutter al PATH editando `~/.zshrc`:
   ```bash
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
   source ~/.zshrc
   ```
4. Verifica:
   ```bash
   flutter --version
   flutter doctor
   ```
5. Si usas Apple Silicon, instala Rosetta:
   ```bash
   sudo softwareupdate --install-rosetta --agree-to-license
   ```

### 2.3 Instalación en Linux

1. Instala dependencias:
   ```bash
   sudo apt update
   sudo apt install -y curl git unzip xz-utils zip libglu1-mesa clang cmake ninja-build pkg-config libgtk-3-dev
   ```
2. Descarga y descomprime:
   ```bash
   mkdir -p ~/development && cd ~/development
   tar xf ~/Downloads/flutter_linux_*-stable.tar.xz
   ```
3. Añade al PATH:
   ```bash
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.bashrc
   source ~/.bashrc
   ```
4. Verifica:
   ```bash
   flutter --version
   flutter doctor
   ```

---

## 3. Configuración de Android Studio y Android SDK

Android Studio es **obligatorio** para compilar APK/AAB, aunque uses VS Code como editor.

### 3.1 Instalación

Descarga desde: https://developer.android.com/studio

- **Windows / Linux**: ejecuta el instalador y acepta los valores por defecto.
- **macOS**: arrastra `Android Studio.app` a `/Applications`.

### 3.2 Primera ejecución

1. Abre Android Studio → asistente de bienvenida → **Standard** install.
2. Acepta la descarga del **Android SDK**, **SDK Platform-Tools** y un **emulador**.
3. Cuando termine, ve a **More Actions → SDK Manager**:
   - Pestaña **SDK Platforms**: marca al menos **Android 14 (API 34)** y **Android 13 (API 33)**.
   - Pestaña **SDK Tools**: marca:
     - Android SDK Build-Tools
     - Android SDK Command-line Tools (latest)
     - Android Emulator
     - Android SDK Platform-Tools
     - Google Play services
   - Aplica y espera a que descargue.

### 3.3 Plugins Flutter y Dart

En Android Studio: **Settings → Plugins** → busca **Flutter** → Install (instala Dart automáticamente) → reinicia.

### 3.4 Aceptar licencias

En terminal:
```bash
flutter doctor --android-licenses
```
Acepta todas con `y`.

### 3.5 Crear un emulador

Android Studio → **Device Manager** → **Create Device** → elige *Pixel 7* → System Image *API 34* → Finish → ▶ Play.

### 3.6 Verificación final

```bash
flutter doctor -v
```
Debe mostrar ✓ en *Flutter*, *Android toolchain* y *Android Studio*.

---

## 4. Configuración de Xcode (solo macOS)

> ⚠️ **iOS solo se puede compilar en macOS.** Windows/Linux no pueden generar IPA.

### 4.1 Instalar Xcode

1. App Store → busca **Xcode** → Instalar (≈10 GB).
2. Abre Xcode una vez para aceptar la licencia.
3. En terminal:
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   sudo xcodebuild -license accept
   ```

### 4.2 CocoaPods

```bash
sudo gem install cocoapods
pod --version
```
Si usas Apple Silicon y falla:
```bash
sudo arch -x86_64 gem install ffi
```

### 4.3 Simulador iOS

```bash
open -a Simulator
```
Verifica con:
```bash
flutter devices
```

### 4.4 Cuenta de desarrollador Apple

Para distribuir en App Store necesitas una cuenta **Apple Developer Program** (USD 99/año): https://developer.apple.com/programs/

En Xcode → **Settings → Accounts** → añade tu Apple ID.

---

## 5. Configuración de la conexión a la base de datos / Backend API

La app Flutter **no se conecta directamente a SQL**. Se conecta a un **backend API** (REST/HTTPS) que a su vez habla con la base de datos.

### 5.1 Localizar el archivo de configuración

Dentro del proyecto, abre:

```
/home/ubuntu/classcontrol_flutter/lib/config/
```

Busca un archivo similar a `api_config.dart`, `constants.dart` o `env.dart`. Si no existe, créalo con este contenido:

```dart
// lib/config/api_config.dart
class ApiConfig {
  // 🌐 URL base del backend
  // - Desarrollo local (emulador Android): http://10.0.2.2:PUERTO
  // - Desarrollo local (simulador iOS):    http://localhost:PUERTO
  // - Producción: https://api.tu-dominio.com
  static const String baseUrl = 'https://api.tu-dominio.com';

  // Versionado del API
  static const String apiVersion = '/api/v1';

  // Timeouts (en milisegundos)
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 20000;

  // URL completa
  static String get url => '$baseUrl$apiVersion';
}
```

### 5.2 Usar variables de entorno (recomendado)

Para no tener que editar el código cada vez, instala el paquete `flutter_dotenv`:

1. En `pubspec.yaml` añade:
   ```yaml
   dependencies:
     flutter_dotenv: ^5.1.0

   flutter:
     assets:
       - .env
   ```
2. Crea un archivo `.env` en la raíz del proyecto:
   ```
   API_BASE_URL=https://api.tu-dominio.com
   API_VERSION=/api/v1
   ```
3. En `lib/main.dart`:
   ```dart
   import 'package:flutter_dotenv/flutter_dotenv.dart';

   Future<void> main() async {
     WidgetsFlutterBinding.ensureInitialized();
     await dotenv.load(fileName: ".env");
     runApp(const MyApp());
   }
   ```
4. Accede así:
   ```dart
   final url = dotenv.env['API_BASE_URL'];
   ```
5. **Importante**: añade `.env` a `.gitignore` para no subir credenciales al repositorio.

### 5.3 Configurar permisos de red

#### Android
Edita `android/app/src/main/AndroidManifest.xml` y dentro de `<manifest>` añade:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```
Si tu backend usa HTTP (no HTTPS) para desarrollo, añade dentro de `<application>`:
```xml
android:usesCleartextTraffic="true"
```

#### iOS
Edita `ios/Runner/Info.plist`. Para permitir HTTP en desarrollo:
```xml
<key>NSAppTransportSecurity</key>
<dict>
  <key>NSAllowsArbitraryLoads</key>
  <true/>
</dict>
```
> ⚠️ Apple **rechazará** apps en producción con `NSAllowsArbitraryLoads=true` si no hay justificación. Usa HTTPS en producción.

### 5.4 Probar la conexión

```bash
flutter run
```
Si ves error `SocketException` o `Connection refused`, revisa:
- Que el backend esté **encendido**.
- Que el dispositivo y el servidor estén en la **misma red Wi-Fi**.
- Que el firewall del servidor permita el puerto.
- Para emulador Android, usa `10.0.2.2` en lugar de `localhost`.

---

## 6. Ejecutar la app en modo desarrollo

### 6.1 Instalar dependencias del proyecto

```bash
cd /home/ubuntu/classcontrol_flutter
flutter pub get
```

### 6.2 Ver dispositivos disponibles

```bash
flutter devices
```
Ejemplo de salida:
```
Pixel 7 API 34 (emulator)  • emulator-5554 • android-x64
iPhone 15 (simulator)      • XXXXXXX       • ios
Chrome (web)               • chrome        • web-javascript
```

### 6.3 Ejecutar en emulador Android

1. Inicia el emulador desde Android Studio → Device Manager.
2. En terminal:
   ```bash
   flutter run
   ```
3. Atajos útiles en consola mientras corre:
   - `r` → hot reload
   - `R` → hot restart
   - `q` → salir

### 6.4 Ejecutar en simulador iOS

```bash
open -a Simulator
cd /home/ubuntu/classcontrol_flutter
flutter run
```

### 6.5 Ejecutar en dispositivo físico Android

1. En el celular: **Ajustes → Acerca del teléfono** → toca 7 veces "Número de compilación" para activar el modo desarrollador.
2. **Opciones de desarrollador → Depuración USB: ON**.
3. Conecta por USB → acepta el permiso de depuración en el celular.
4. Verifica:
   ```bash
   flutter devices
   ```
5. Ejecuta:
   ```bash
   flutter run
   ```

### 6.6 Ejecutar en dispositivo físico iOS

1. Conecta el iPhone por cable USB.
2. Confía en el ordenador en el iPhone.
3. Abre `ios/Runner.xcworkspace` en Xcode.
4. En *Signing & Capabilities* selecciona tu equipo (Team).
5. Selecciona el iPhone como destino y pulsa ▶, o desde terminal:
   ```bash
   flutter run --release -d <id-del-iphone>
   ```
6. La primera vez: en iPhone ve a **Ajustes → General → VPN y gestión de dispositivos** → confía en tu certificado de desarrollador.

---

## 7. Compilar APK para Android

El APK sirve para **instalar manualmente** o para distribución directa (no a Play Store).

### 7.1 APK único (debug)

```bash
flutter build apk --debug
```
Salida: `build/app/outputs/flutter-apk/app-debug.apk`

### 7.2 APK release

> Antes necesitas configurar la firma (sección 10).

```bash
flutter build apk --release
```
Salida: `build/app/outputs/flutter-apk/app-release.apk`

### 7.3 APK divididos por arquitectura (más ligeros)

```bash
flutter build apk --split-per-abi --release
```
Salida:
- `app-armeabi-v7a-release.apk` (móviles antiguos, 32-bit)
- `app-arm64-v8a-release.apk` (mayoría actual, 64-bit)
- `app-x86_64-release.apk` (emuladores)

### 7.4 Instalar el APK manualmente

```bash
adb install build/app/outputs/flutter-apk/app-release.apk
```
O transfiérelo al móvil y ábrelo (debe permitir "Instalar apps desconocidas").

---

## 8. Compilar AAB para Google Play Store

Google Play **exige el formato AAB** (Android App Bundle) desde 2021.

### 8.1 Pasos previos obligatorios

1. Tener un **keystore** configurado (sección 10.1).
2. Tener un **applicationId** único en `android/app/build.gradle`:
   ```gradle
   defaultConfig {
       applicationId "com.tuempresa.classcontrol"
       minSdkVersion 21
       targetSdkVersion 34
       versionCode 1
       versionName "1.0.0"
   }
   ```
3. Cada nueva versión subida a Play debe incrementar `versionCode`.

### 8.2 Generar el AAB

```bash
cd /home/ubuntu/classcontrol_flutter
flutter clean
flutter pub get
flutter build appbundle --release
```
Salida: `build/app/outputs/bundle/release/app-release.aab`

### 8.3 Subir a Google Play

1. Crea la app en **Google Play Console**: https://play.google.com/console (cuota única USD 25).
2. Menú izquierdo → **Producción → Crear nueva versión**.
3. Sube el archivo `app-release.aab`.
4. Completa: descripción, capturas (mínimo 2 por dispositivo), icono 512x512, gráfico 1024x500, política de privacidad (URL).
5. Cumplimenta los cuestionarios: clasificación de contenido, anuncios, seguridad de datos.
6. **Enviar para revisión**. Suele tardar entre 1 y 7 días.

---

## 9. Compilar para iOS y preparar para App Store

### 9.1 Configuración del proyecto Xcode

1. Abre el workspace (no el `.xcodeproj`):
   ```bash
   open ios/Runner.xcworkspace
   ```
2. Selecciona el target **Runner** → pestaña **General**:
   - **Display Name**: ClassControl
   - **Bundle Identifier**: `com.tuempresa.classcontrol`
   - **Version**: 1.0.0
   - **Build**: 1
3. Pestaña **Signing & Capabilities**:
   - Marca **Automatically manage signing**.
   - Selecciona tu **Team** (Apple Developer).

### 9.2 Crear la app en App Store Connect

1. Entra a https://appstoreconnect.apple.com → **My Apps → +**.
2. Plataforma: iOS. Nombre, idioma principal, Bundle ID (el mismo de Xcode), SKU (texto libre, ej. `classcontrol-001`).

### 9.3 Construir el IPA con Flutter

```bash
flutter build ipa --release
```
Salida: `build/ios/ipa/classcontrol_flutter.ipa`

### 9.4 Subir con Transporter (más fácil) o Xcode

**Opción A - Transporter (recomendado):**
1. Descarga **Transporter** desde la Mac App Store.
2. Inicia sesión con tu Apple ID de desarrollador.
3. Arrastra el `.ipa` → **Deliver**.

**Opción B - Xcode:**
1. En Xcode → menú **Product → Archive**.
2. Cuando termine: ventana **Organizer** → selecciona el archive → **Distribute App → App Store Connect → Upload**.

### 9.5 Enviar a revisión

En App Store Connect:
1. Selecciona la build subida (puede tardar 15–30 min en aparecer).
2. Completa metadatos: capturas (6.7", 6.5", 5.5"), descripción, palabras clave, URL de privacidad, categoría.
3. Cuestionario de cifrado y privacidad de datos.
4. **Submit for Review**. Apple revisa en 24–48 h normalmente.

---

## 10. Configuración de firma de aplicaciones

### 10.1 Firma para Android (Keystore)

#### Crear el keystore

```bash
keytool -genkey -v -keystore ~/classcontrol-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias classcontrol
```
Te pedirá:
- Contraseña del keystore (guárdala).
- Nombre, organización, ciudad, país.
- Contraseña del alias (puede ser la misma).

> ⚠️ **Guarda el archivo `.jks` y las contraseñas en un lugar seguro.** Si los pierdes **no podrás actualizar tu app en Play Store nunca más**.

#### Crear `android/key.properties`

```properties
storePassword=TU_PASSWORD_KEYSTORE
keyPassword=TU_PASSWORD_ALIAS
keyAlias=classcontrol
storeFile=/ruta/absoluta/a/classcontrol-keystore.jks
```
Añade `key.properties` a `.gitignore`.

#### Editar `android/app/build.gradle`

Antes de `android {`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}
```
Dentro de `android {`, añade:
```gradle
signingConfigs {
    release {
        keyAlias keystoreProperties['keyAlias']
        keyPassword keystoreProperties['keyPassword']
        storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
        storePassword keystoreProperties['storePassword']
    }
}
buildTypes {
    release {
        signingConfig signingConfigs.release
        minifyEnabled true
        shrinkResources true
    }
}
```

Verifica:
```bash
flutter build apk --release
```

### 10.2 Firma para iOS (Certificados y Provisioning)

Apple usa dos elementos: **Certificado de distribución** + **Provisioning Profile**.

#### Opción rápida (recomendada) — Automatic Signing

1. En Xcode → **Runner → Signing & Capabilities**.
2. Marca **Automatically manage signing**.
3. Selecciona tu **Team**.
4. Xcode generará el certificado y perfil automáticamente.

#### Opción manual

1. **developer.apple.com → Certificates, IDs & Profiles**:
   - Crea un **App ID** con tu Bundle Identifier.
   - Crea un **Distribution Certificate** (`.cer`).
   - Crea un **Provisioning Profile** tipo *App Store* asociado al App ID y al certificado.
2. Descarga y haz doble clic en el `.cer` y `.mobileprovision`.
3. En Xcode desactiva *Automatic* y selecciona tu perfil manualmente.

#### Verificar la firma

```bash
flutter build ipa --release
```
Si falla, revisa que:
- El Bundle ID en Xcode coincida con el de App Store Connect.
- El certificado no esté expirado (válido 1 año).
- Tu Apple Developer Program esté activo.

---

## 11. Solución de problemas comunes

### 11.1 `flutter doctor` muestra errores

| Problema | Solución |
|----------|----------|
| `Android licenses not accepted` | `flutter doctor --android-licenses` y aceptar todo con `y` |
| `cmdline-tools component is missing` | Android Studio → SDK Manager → SDK Tools → marca **Android SDK Command-line Tools (latest)** |
| `Xcode installation is incomplete` | `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer` |
| `CocoaPods not installed` | `sudo gem install cocoapods` |
| Flutter no se reconoce en terminal | Revisar PATH (sección 2) y reiniciar la terminal |

### 11.2 Errores de compilación

**`Gradle task assembleDebug failed`**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

**`Execution failed for task ':app:processReleaseResources'`**
- Verifica que `minSdkVersion` sea ≥ 21.
- Revisa que el `applicationId` no tenga guiones.

**`Could not resolve com.android.tools.build:gradle`**
- Sin conexión o proxy. Verifica internet.
- Actualiza Gradle Wrapper: edita `android/gradle/wrapper/gradle-wrapper.properties`.

### 11.3 Errores en iOS

**`No valid code signing certificates were found`**
- Abre Xcode → Settings → Accounts → Manage Certificates → **+** → *Apple Distribution*.

**`CocoaPods could not find compatible versions for pod ...`**
```bash
cd ios
pod repo update
pod install --repo-update
cd ..
flutter clean
```

**`The sandbox is not in sync with the Podfile.lock`**
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
```

### 11.4 Errores de red

| Error | Causa probable |
|-------|----------------|
| `SocketException: Failed host lookup` | DNS o sin internet en el emulador |
| `Connection refused` | Backend apagado o URL incorrecta |
| `HandshakeException` | Certificado HTTPS inválido o auto-firmado |
| `CleartextNotPermitted` en Android | Falta `usesCleartextTraffic="true"` en Manifest |
| `App Transport Security` en iOS | Configurar `NSAppTransportSecurity` en Info.plist |

### 11.5 La app crashea al abrir en release pero no en debug

- Suele ser ofuscación de código. Añade en `android/app/proguard-rules.pro`:
  ```
  -keep class io.flutter.** { *; }
  -keep class com.google.firebase.** { *; }
  ```
- Verifica que todos los assets estén declarados en `pubspec.yaml`.

### 11.6 Hot reload no funciona

- Asegúrate de estar en `flutter run` y no en `flutter run --release`.
- Pulsa `R` (hot restart) si los cambios afectan `main()` o `initState`.

### 11.7 Tamaño del APK muy grande

```bash
flutter build apk --split-per-abi --release
flutter build appbundle --release   # Recomendado, Play optimiza por dispositivo
```

### 11.8 Limpieza total cuando nada funciona

```bash
flutter clean
rm -rf build .dart_tool
rm pubspec.lock
flutter pub get
cd ios && rm -rf Pods Podfile.lock && pod install && cd ..
flutter run
```

---

## Recursos oficiales

- Documentación Flutter: https://docs.flutter.dev
- Pub.dev (paquetes): https://pub.dev
- Google Play Console: https://play.google.com/console
- App Store Connect: https://appstoreconnect.apple.com
- Apple Developer: https://developer.apple.com
- Material Design: https://m3.material.io

---

## Checklist final antes de publicar

### Android
- [ ] `applicationId` único y definitivo.
- [ ] `versionCode` y `versionName` actualizados.
- [ ] Keystore guardado en lugar seguro y respaldado.
- [ ] `key.properties` en `.gitignore`.
- [ ] Icono adaptativo en `android/app/src/main/res/`.
- [ ] Permisos solo los necesarios en `AndroidManifest.xml`.
- [ ] Política de privacidad publicada (URL accesible).
- [ ] `flutter build appbundle --release` sin errores.

### iOS
- [ ] Bundle Identifier definitivo.
- [ ] Versión y Build actualizados.
- [ ] Apple Developer Program activo.
- [ ] Certificado de distribución válido.
- [ ] Iconos en todas las resoluciones requeridas.
- [ ] Privacy strings en `Info.plist` (cámara, ubicación, etc.).
- [ ] `flutter build ipa --release` sin errores.

---

✅ **¡Felicidades!** Si seguiste todos los pasos, tu app **ClassControl** está lista para llegar a millones de usuarios. Cualquier duda, vuelve a la sección 11 (Solución de problemas) o consulta la documentación oficial de Flutter.
