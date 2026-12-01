# GlowUp Quest para Android (Capacitor)

Estado: proyecto PREPARADO. El APK aún NO está compilado (el entorno donde se preparó no tenía JDK, Android SDK ni Internet).

## Requisitos en tu computadora
- Node.js 20 o superior (recomendado 22)
- JDK 21
- Android Studio (instala Android SDK). Define ANDROID_HOME (Windows: %LOCALAPPDATA%\Android\Sdk) y acepta licencias: sdkmanager --licenses
- Internet solo para compilar (descarga dependencias)

## Generar app-debug.apk
Windows: ejecuta `build-apk.bat`  |  Mac/Linux: `./build-apk.sh`
Resultado: android/app/build/outputs/apk/debug/app-debug.apk

## Instalar en el teléfono
Pasa el APK al celular y ábrelo (permite instalar apps desconocidas), o con depuración USB: `adb install -r app-debug.apk`

## Archivos
- www/index.html: la app (original en original/), con botón atrás de Android y barra de estado oscura.
- assets/: icono y pantalla de carga; capacitor-assets genera todos los tamaños.
- capacitor.config.json: id com.glowupquest.app, splash y barra de estado.
- patch-manifest.js: orientación vertical.

## Datos
El progreso del navegador NO pasa solo a la app instalada. En la versión web: Perfil > Copia de seguridad > copiar texto; en Android: pegar y pulsar Importar.

## APK release firmado (más adelante)
1. keytool -genkey -v -keystore glowup.jks -keyalg RSA -keysize 2048 -validity 10000 -alias glowup
2. Guarda el .jks y sus contraseñas (si lo pierdes no podrás actualizar la app).
3. Android Studio: Build > Generate Signed Bundle / APK > APK > glowup.jks > release.
4. O por consola: cd android && gradlew assembleRelease y firma con apksigner.

## Compilar el APK en la nube (GitHub Actions, gratis, sin instalar nada)
1. Entra en https://github.com/new, ponle nombre (ej. glowup-quest), déjalo vacío y pulsa Create repository.
2. En la página del repositorio pulsa "uploading an existing file" y arrastra TODO el contenido de esta carpeta. Importante: la carpeta oculta .github debe subirse (en Windows: Vista > Elementos ocultos; en Mac: Cmd+Mayús+.). Si el navegador no la sube, usa GitHub Desktop.
3. Pulsa Commit changes. Se ejecuta solo; también puedes ir a Actions > Build APK > Run workflow.
4. Al terminar (5-10 min, check verde), abre la ejecución y descarga "GlowUpQuest-apk" (zip con GlowUpQuest.apk) desde Artifacts.
5. Descomprime, pasa GlowUpQuest.apk al celular y ábrelo (permite instalar apps desconocidas).
Si sale una X roja: abre el paso que falló y mándame el texto del error.
