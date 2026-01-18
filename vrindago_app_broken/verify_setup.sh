#!/bin/bash

# Vrindago App - Phase 1 Setup Verification Script
# Checks if everything is ready to run the app

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║    Vrindago App - Phase 1 Setup Verification              ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

PROJECT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$PROJECT_DIR"

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counters
PASSED=0
FAILED=0
WARNING=0

# Check functions
check_flutter() {
    if command -v flutter &> /dev/null; then
        echo -e "${GREEN}✓${NC} Flutter installed"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} Flutter NOT installed"
        ((FAILED++))
    fi
}

check_dart() {
    if command -v dart &> /dev/null; then
        echo -e "${GREEN}✓${NC} Dart installed"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} Dart NOT installed"
        ((FAILED++))
    fi
}

check_project_structure() {
    if [ -f "pubspec.yaml" ] && [ -d "lib" ]; then
        echo -e "${GREEN}✓${NC} Project structure OK"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} Project structure INVALID"
        ((FAILED++))
    fi
}

check_firebase_config() {
    if [ -f "lib/firebase_options.dart" ]; then
        echo -e "${GREEN}✓${NC} Firebase options file exists"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} Firebase options missing (will generate)"
        ((WARNING++))
    fi
}

check_android_manifest() {
    if [ -f "android/app/src/main/AndroidManifest.xml" ]; then
        echo -e "${GREEN}✓${NC} Android manifest exists"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} Android manifest missing"
        ((WARNING++))
    fi
}

check_google_services() {
    if [ -f "android/app/google-services.json" ]; then
        echo -e "${GREEN}✓${NC} google-services.json found"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} google-services.json NOT found (required)"
        echo "   → Download from Firebase Console"
        ((WARNING++))
    fi
}

check_ios_config() {
    if [ -f "ios/Runner/GoogleService-Info.plist" ]; then
        echo -e "${GREEN}✓${NC} GoogleService-Info.plist found"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} GoogleService-Info.plist NOT found (optional for iOS)"
        ((WARNING++))
    fi
}

check_dependencies() {
    if [ -f "pubspec.lock" ]; then
        echo -e "${GREEN}✓${NC} Dependencies installed"
        ((PASSED++))
    else
        echo -e "${YELLOW}⚠${NC} Dependencies NOT installed"
        echo "   → Run: flutter pub get"
        ((WARNING++))
    fi
}

check_dart_files() {
    DART_FILES=$(find lib -name "*.dart" | wc -l)
    if [ "$DART_FILES" -gt 10 ]; then
        echo -e "${GREEN}✓${NC} Dart files found ($DART_FILES files)"
        ((PASSED++))
    else
        echo -e "${RED}✗${NC} Dart files missing"
        ((FAILED++))
    fi
}

# Run checks
echo "📋 CHECKING ENVIRONMENT"
echo "─────────────────────────────────────────────────────"
check_flutter
check_dart
echo ""

echo "📁 CHECKING PROJECT FILES"
echo "─────────────────────────────────────────────────────"
check_project_structure
check_dart_files
check_firebase_config
check_android_manifest
echo ""

echo "🔧 CHECKING FIREBASE CONFIGURATION"
echo "─────────────────────────────────────────────────────"
check_google_services
check_ios_config
echo ""

echo "📦 CHECKING DEPENDENCIES"
echo "─────────────────────────────────────────────────────"
check_dependencies
echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                    TEST SUMMARY                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "  ${GREEN}Passed:${NC}  $PASSED"
echo -e "  ${YELLOW}Warnings:${NC} $WARNING"
echo -e "  ${RED}Failed:${NC}  $FAILED"
echo ""

if [ $FAILED -eq 0 ]; then
    if [ $WARNING -eq 0 ]; then
        echo -e "${GREEN}✓ Everything is ready! Run: flutter run${NC}"
    else
        echo -e "${YELLOW}⚠ Setup mostly complete. Address warnings before running.${NC}"
        echo ""
        echo "REQUIRED BEFORE RUNNING:"
        [ ! -f "android/app/google-services.json" ] && echo "  1. Download google-services.json from Firebase"
        [ ! -f "pubspec.lock" ] && echo "  2. Run: flutter pub get"
    fi
else
    echo -e "${RED}✗ Setup incomplete. Fix errors before running.${NC}"
fi

echo ""
