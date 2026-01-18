#!/bin/bash

# Vrindago App - Quick Setup Script
# This script automates the initial setup of the Vrindago Flutter app

echo "🎉 Welcome to Vrindago App Setup!"
echo "=================================="
echo ""

# Check Flutter installation
echo "📋 Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "Visit: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version)"
echo ""

# Navigate to project directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo "📁 Project directory: $(pwd)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo ""
echo "⚙️  Configuring Firebase..."
echo "Make sure you have:"
echo "  1. Created a Firebase project named 'vrindago-project'"
echo "  2. Registered Android app (package: com.vrindago.app)"
echo "  3. Registered iOS app (bundle: com.vrindago.app)"
echo "  4. Downloaded google-services.json and GoogleService-Info.plist"
echo ""
echo "Run the following command to link Firebase:"
echo "  flutterfire configure --project=vrindago-project"
echo ""

# Check for Firebase config files
if [ ! -f "android/app/google-services.json" ]; then
    echo "⚠️  Warning: android/app/google-services.json not found"
    echo "   Download it from Firebase Console"
fi

if [ ! -f "ios/Runner/GoogleService-Info.plist" ]; then
    echo "⚠️  Warning: ios/Runner/GoogleService-Info.plist not found"
    echo "   Download it from Firebase Console"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 Next steps:"
echo "  1. Complete Firebase configuration (if needed)"
echo "  2. Run: flutter run"
echo "  3. Test the app on your device/emulator"
echo ""
echo "📚 For detailed setup instructions, see SETUP_GUIDE.md"
