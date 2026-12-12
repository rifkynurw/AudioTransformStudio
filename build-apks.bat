@echo off
setlocal
echo === Audio Transform Studio - Build Debug & Release APKs ===

if not exist release-signing.jks (
    echo Generating release keystore...
    keytool -genkeypair -v -keystore release-signing.jks -alias ats_release -keyalg RSA -keysize 2048 -validity 10000 -storepass audiotransform2026 -keypass audiotransform2026 -dname "CN=AudioTransformStudio, OU=DSP, O=AudioTransformStudio, L=Ponorogo, C=ID"
)

set ATS_KEYSTORE_PATH=%cd%\release-signing.jks
set ATS_KEYSTORE_PASS=audiotransform2026
set ATS_KEY_ALIAS=ats_release
set ATS_KEY_PASS=audiotransform2026

where gradlew.bat >nul 2>nul
if %errorlevel%==0 (
    call gradlew.bat testDebugUnitTest assembleDebug assembleRelease
) else (
    gradle testDebugUnitTest assembleDebug assembleRelease
)

if %errorlevel% neq 0 (
    echo [ERROR] Gradle build failed!
    exit /b %errorlevel%
)

if not exist dist mkdir dist
copy /Y app\build\outputs\apk\debug\app-debug.apk dist\AudioTransformStudio-debug.apk
copy /Y app\build\outputs\apk\release\app-release.apk dist\AudioTransformStudio-release.apk

echo === BUILD SUCCESS ===
dir dist
