@echo off
REM Vrindago App - Quick Setup Script for Windows

echo.
echo 🎉 Welcome to Vrindago App Setup!
echo ==================================
echo.

REM Check Flutter installation
echo 📋 Checking Flutter installation...
where flutter >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Flutter is not installed. Please install Flutter first.
    echo Visit: https://flutter.dev/docs/get-started/install
    exit /b 1
)

for /f "delims=" %%i in ('flutter --version') do set VERSION=%%i
echo ✅ Flutter found: %VERSION%
echo.

REM Get project directory
set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%"

echo 📁 Project directory: %cd%
echo.

REM Install dependencies
echo 📦 Installing dependencies...
call flutter pub get

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to install dependencies
    exit /b 1
)
echo ✅ Dependencies installed successfully
echo.

echo ⚙️  Configuring Firebase...
echo Make sure you have:
echo   1. Created a Firebase project named 'vrindago-project'
echo   2. Registered Android app (package: com.vrindago.app)
echo   3. Registered iOS app (bundle: com.vrindago.app)
echo   4. Downloaded google-services.json and GoogleService-Info.plist
echo.
echo Run the following command to link Firebase:
echo   flutterfire configure --project=vrindago-project
echo.

REM Check for Firebase config files
if not exist "android\app\google-services.json" (
    echo ⚠️  Warning: android\app\google-services.json not found
    echo    Download it from Firebase Console
)

if not exist "ios\Runner\GoogleService-Info.plist" (
    echo ⚠️  Warning: ios\Runner\GoogleService-Info.plist not found
    echo    Download it from Firebase Console
)

echo.
echo ✅ Setup complete!
echo.
echo 🚀 Next steps:
echo   1. Complete Firebase configuration (if needed)
echo   2. Run: flutter run
echo   3. Test the app on your device/emulator
echo.
echo 📚 For detailed setup instructions, see SETUP_GUIDE.md
