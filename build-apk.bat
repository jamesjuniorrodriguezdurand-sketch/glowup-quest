@echo off
call npm install || exit /b 1
if not exist android call npx cap add android || exit /b 1
call node patch-manifest.js || exit /b 1
call npx capacitor-assets generate --android || exit /b 1
call npx cap sync android || exit /b 1
cd android
call gradlew.bat assembleDebug || exit /b 1
echo APK: android\app\build\outputs\apk\debug\app-debug.apk
