#!/usr/bin/env bash
set -e
npm install
[ -d android ] || npx cap add android
node patch-manifest.js
npx capacitor-assets generate --android
npx cap sync android
(cd android && ./gradlew assembleDebug)
echo "APK: android/app/build/outputs/apk/debug/app-debug.apk"
