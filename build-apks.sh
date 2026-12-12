#!/usr/bin/env bash
set -euo pipefail

echo "=== Audio Transform Studio - Build Debug & Release APKs ==="

if [ ! -f release-signing.jks ]; then
  keytool -genkeypair -v     -keystore release-signing.jks     -alias ats_release     -keyalg RSA -keysize 2048 -validity 10000     -storepass audiotransform2026     -keypass audiotransform2026     -dname "CN=AudioTransformStudio, OU=DSP, O=AudioTransformStudio, L=Ponorogo, C=ID"
fi

export ATS_KEYSTORE_PATH="$(pwd)/release-signing.jks"
export ATS_KEYSTORE_PASS="audiotransform2026"
export ATS_KEY_ALIAS="ats_release"
export ATS_KEY_PASS="audiotransform2026"

if [ -x "./gradlew" ]; then
  ./gradlew testDebugUnitTest assembleDebug assembleRelease
else
  gradle testDebugUnitTest assembleDebug assembleRelease
fi

mkdir -p dist
cp app/build/outputs/apk/debug/app-debug.apk dist/AudioTransformStudio-debug.apk
cp app/build/outputs/apk/release/app-release.apk dist/AudioTransformStudio-release.apk

echo "=== BUILD SUCCESS ==="
ls -lh dist/
