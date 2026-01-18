@echo off
REM Vrindago App - Phase 1 Setup Verification Script (Windows)
REM Checks if everything is ready to run the app

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║    Vrindago App - Phase 1 Setup Verification              ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

setlocal enabledelayedexpansion
set PASSED=0
set FAILED=0
set WARNING=0

REM Check Flutter
echo 📋 CHECKING ENVIRONMENT
echo ─────────────────────────────────────────────────────
where flutter >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✓ Flutter installed
    set /a PASSED+=1
) else (
    echo ✗ Flutter NOT installed
    set /a FAILED+=1
)

REM Check Dart
where dart >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo ✓ Dart installed
    set /a PASSED+=1
) else (
    echo ✗ Dart NOT installed
    set /a FAILED+=1
)
echo.

REM Check Project Structure
echo 📁 CHECKING PROJECT FILES
echo ─────────────────────────────────────────────────────
if exist "pubspec.yaml" if exist "lib" (
    echo ✓ Project structure OK
    set /a PASSED+=1
) else (
    echo ✗ Project structure INVALID
    set /a FAILED+=1
)

REM Count Dart files
setlocal enabledelayedexpansion
set count=0
for /r lib %%f in (*.dart) do set /a count+=1
if !count! geq 10 (
    echo ✓ Dart files found (!count! files^)
    set /a PASSED+=1
) else (
    echo ✗ Dart files missing (!count! found^)
    set /a FAILED+=1
)
endlocal enabledelayedexpansion
echo.

REM Check Firebase config
echo 🔧 CHECKING FIREBASE CONFIGURATION
echo ─────────────────────────────────────────────────────
if exist "lib\firebase_options.dart" (
    echo ✓ Firebase options file exists
    set /a PASSED+=1
) else (
    echo ⚠ Firebase options missing (will generate)
    set /a WARNING+=1
)

if exist "android\app\google-services.json" (
    echo ✓ google-services.json found
    set /a PASSED+=1
) else (
    echo ⚠ google-services.json NOT found (required^)
    echo    ^→ Download from Firebase Console
    set /a WARNING+=1
)

if exist "ios\Runner\GoogleService-Info.plist" (
    echo ✓ GoogleService-Info.plist found
    set /a PASSED+=1
) else (
    echo ⚠ GoogleService-Info.plist NOT found (optional for iOS^)
    set /a WARNING+=1
)
echo.

REM Check Dependencies
echo 📦 CHECKING DEPENDENCIES
echo ─────────────────────────────────────────────────────
if exist "pubspec.lock" (
    echo ✓ Dependencies installed
    set /a PASSED+=1
) else (
    echo ⚠ Dependencies NOT installed
    echo    ^→ Run: flutter pub get
    set /a WARNING+=1
)
echo.

REM Summary
echo ╔════════════════════════════════════════════════════════════╗
echo ║                    TEST SUMMARY                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo   Passed:  %PASSED%
echo   Warnings: %WARNING%
echo   Failed:  %FAILED%
echo.

if %FAILED% EQU 0 (
    if %WARNING% EQU 0 (
        echo ✓ Everything is ready! Run: flutter run
    ) else (
        echo ⚠ Setup mostly complete. Address warnings before running.
        echo.
        echo REQUIRED BEFORE RUNNING:
        if not exist "android\app\google-services.json" echo   1. Download google-services.json from Firebase
        if not exist "pubspec.lock" echo   2. Run: flutter pub get
    )
) else (
    echo ✗ Setup incomplete. Fix errors before running.
)

echo.
pause
