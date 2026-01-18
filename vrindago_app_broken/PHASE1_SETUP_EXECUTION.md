# 🚀 PHASE 1 SETUP & TEST - EXECUTION GUIDE

## Goal: Get Vrindago App Running on Your Device

**Date**: January 18, 2026  
**Status**: Starting Setup  
**Target**: App running + all features tested

---

## STEP 1: Firebase Project Setup (10 minutes)

### 1.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Create a new project"**
3. Project name: `vrindago-project`
4. Uncheck "Enable Google Analytics" (for now)
5. Click **Create Project**
6. Wait for project to initialize

### 1.2 Register Android App

1. In Firebase Console, click the **Android icon** (or "+ Add app")
2. **Android package name**: `com.vrindago.app`
3. Click **Register app**
4. **Download** `google-services.json`
5. Save it to: `vrindago_app/android/app/google-services.json`

### 1.3 Register iOS App (Optional, but recommended)

1. Click **iOS icon** or **"+ Add app"** again
2. **iOS bundle ID**: `com.vrindago.app`
3. Click **Register app**
4. **Download** `GoogleService-Info.plist`
5. Save it to: `vrindago_app/ios/Runner/GoogleService-Info.plist`

### 1.4 Setup Authentication

1. Go to **Authentication** tab in Firebase Console
2. Click **Get started**
3. Enable **Email/Password**:
   - Click **Email/Password**
   - Toggle **Enable**
   - Click **Save**

✅ **Firebase project is ready!**

---

## STEP 2: Configure Firebase CLI (5 minutes)

### 2.1 Install FlutterFire CLI (if not already installed)

```bash
dart pub global activate flutterfire_cli
```

### 2.2 Configure Firebase for Flutter

Navigate to your project and run:

```bash
cd k:\Downloads\VRINDAGO APP\vrindago_app

flutterfire configure --project=vrindago-project
```

This will:
- Auto-detect platforms (Android/iOS)
- Generate `firebase_options.dart`
- Update configuration files automatically

✅ **Firebase configured in Flutter!**

---

## STEP 3: Install Dependencies (5 minutes)

Run in the project directory:

```bash
cd k:\Downloads\VRINDAGO APP\vrindago_app

flutter pub get
```

This will:
- Download all 20+ dependencies
- Build cache
- Generate lock file

✅ **Dependencies installed!**

---

## STEP 4: Prepare Device/Emulator (varies)

### Option A: Android Emulator

```bash
# List available emulators
flutter emulators

# Launch an emulator
flutter emulators launch <emulator_name>

# Wait for emulator to fully load (1-2 minutes)
```

### Option B: Physical Android Device

1. Enable USB Debugging:
   - Settings → Developer Options → USB Debugging
2. Connect via USB cable
3. Allow debugging prompt on device

### Option C: iOS Simulator

```bash
# Launch iOS simulator
open -a Simulator
```

### Option D: Physical iPhone

1. Set up Xcode signing
2. Connect via USB
3. Allow device prompts

---

## STEP 5: Build & Run the App (2-5 minutes)

### 5.1 Run the App

```bash
cd k:\Downloads\VRINDAGO APP\vrindago_app

flutter run
```

If multiple devices are connected, you can specify:

```bash
flutter run -d <device_id>
```

### 5.2 What to Expect

- **First run**: 2-5 minutes (compilation)
- **Subsequent runs**: 30-60 seconds
- App should launch with splash screen
- Auto-navigates to login screen

✅ **App is running!**

---

## STEP 6: Test Phase 1 Features (10 minutes)

### 6.1 Test Sign Up

1. **See**: Login screen with "Sign up" link
2. **Click**: "Sign up" button
3. **Fill in**:
   - Name: `Test User`
   - Email: `test@vrindago.com`
   - Password: `Test@123456`
   - Confirm Password: `Test@123456`
4. **Agree**: Terms & Conditions checkbox
5. **Click**: "Create Account"
6. **Verify**: Auto-navigates to Home screen

✅ **Sign Up Works!**

### 6.2 Test Home Dashboard

1. **See**: Welcome message "Welcome, Test User!"
2. **See**: Quick access grid with 4 cards
3. **See**: Featured places section
4. **See**: Upcoming events section
5. **See**: Bottom navigation with 5 tabs

✅ **Home Dashboard Works!**

### 6.3 Test Profile Tab

1. **Click**: Profile icon (bottom right)
2. **See**: Your profile with name, email
3. **Click**: Edit Profile button
4. **Change**: Name to `Test User Updated`
5. **Fill**: Phone: `+91-9876543210`
6. **Fill**: Bio: `Spiritual traveler from India`
7. **Click**: Save
8. **Verify**: Data updates and saves message appears
9. **Check Firestore**: Data saved in database

✅ **Profile Management Works!**

### 6.4 Test Navigation

1. **Click** each bottom tab:
   - Home ✓
   - Temples (Coming soon message)
   - Rooms (Coming soon message)
   - Food (Coming soon message)
   - Profile ✓
2. **Verify**: Smooth transitions between tabs
3. **Verify**: Tabs maintain their state

✅ **Navigation Works!**

### 6.5 Test Logout

1. **Go to**: Profile tab
2. **Scroll down**: Find "Logout" button
3. **Click**: Logout
4. **Confirm**: Click "Logout" in dialog
5. **Verify**: Redirects to Login screen
6. **See**: All user data cleared

✅ **Logout Works!**

### 6.6 Test Login Again

1. **From**: Login screen
2. **Fill in**:
   - Email: `test@vrindago.com`
   - Password: `Test@123456`
3. **Click**: Login button
4. **Verify**: Auto-navigates to Home
5. **Verify**: Profile data loads correctly
6. **Verify**: Session persists

✅ **Login Works & Session Persists!**

### 6.7 Test Theme (Optional)

1. **Device Settings**: Dark Mode
2. **Relaunch**: `flutter run`
3. **Verify**: App switches to dark theme

✅ **Theme System Works!**

---

## STEP 7: Verify Firebase Integration (5 minutes)

### 7.1 Check Firestore Database

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select `vrindago-project`
3. Go to **Firestore Database** tab
4. **Collections** should show:
   - `users` collection
   - User documents inside with your data

### 7.2 Check Firebase Auth

1. Go to **Authentication** tab
2. **Users** section should show:
   - Your test account
   - Email: `test@vrindago.com`
   - Sign-up date

✅ **Firebase Integration Verified!**

---

## 🎯 PHASE 1 TESTING CHECKLIST

```
AUTHENTICATION
☐ Sign up creates account
☐ Form validation works
☐ Error messages display
☐ Firebase creates user

LOGIN/LOGOUT
☐ Login works with correct credentials
☐ Wrong password shows error
☐ Logout clears session
☐ Session persists after close

PROFILE
☐ Profile data displays
☐ Edit profile works
☐ Save changes to Firestore
☐ Changes reflect immediately

NAVIGATION
☐ Bottom nav has 5 tabs
☐ Tab switching works
☐ Tabs maintain state
☐ Smooth animations

DESIGN
☐ Colors are correct
☐ Text is readable
☐ Layout is responsive
☐ Buttons have feedback

FIREBASE
☐ Users collection created
☐ User data in Firestore
☐ Real-time sync works
☐ No errors in console
```

---

## ⚠️ TROUBLESHOOTING

### Issue: `firebase_options.dart` not found

**Solution:**
```bash
flutterfire configure --project=vrindago-project
```

### Issue: Android build fails

**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: iOS pod dependency error

**Solution:**
```bash
cd ios
rm -rf Pods
rm Podfile.lock
cd ..
flutter pub get
flutter run
```

### Issue: Emulator won't launch

**Solution:**
```bash
flutter emulators
flutter emulators launch <emulator_name> --cold-boot
```

### Issue: App crashes on startup

**Solution:**
1. Check console logs: `flutter logs`
2. Check Firebase credentials
3. Check Firestore security rules
4. See SETUP_GUIDE.md troubleshooting

### Issue: Firestore permission denied

**Solution:**
1. Go to Firestore in Firebase Console
2. Go to **Rules** tab
3. Replace with rules from `firestore.rules`
4. Click **Publish**

---

## ✅ SUCCESS INDICATORS

You'll know Phase 1 is working when:

✅ App launches to splash screen  
✅ Can create new account  
✅ Can view home dashboard  
✅ Can edit profile  
✅ Data persists in Firestore  
✅ Can logout and login again  
✅ No console errors  
✅ Smooth 60 FPS animations  

---

## 📊 PHASE 1 TEST RESULTS TEMPLATE

```
PHASE 1 TEST RESULTS
════════════════════════════════════════

Test Date:        [Date]
Tester:           [Name]
Device:           [Device/Emulator]
OS Version:       [Version]

FEATURE TESTS
─────────────────────────────────────────
Authentication:   ✅ / ⚠️ / ❌
Profile Mgmt:     ✅ / ⚠️ / ❌
Navigation:       ✅ / ⚠️ / ❌
Design/UI:        ✅ / ⚠️ / ❌
Firebase:         ✅ / ⚠️ / ❌

PERFORMANCE
─────────────────────────────────────────
Startup Time:     [X] seconds
Screen Load:      [X] seconds
Frame Rate:       [X] FPS

ISSUES FOUND
─────────────────────────────────────────
• [Issue 1]
• [Issue 2]
• [Issue 3]

STATUS: ✅ PASS / ⚠️ NEEDS FIXES
════════════════════════════════════════
```

---

## 🎉 PHASE 1 COMPLETE

Once all tests pass:

1. ✅ Phase 1 is production-ready
2. ✅ Ready for Phase 2 features
3. ✅ Can be shared with beta testers
4. ✅ Foundation is solid

---

## 🚀 NEXT: PHASE 2

After Phase 1 testing passes, you can start:
- Temple Directory (Week 1-2)
- Room Listings (Week 3-4)
- Food Finder (Week 5-6)

See PROJECT_STATUS.md for Phase 2 roadmap.

---

**Status**: Ready to Execute  
**Time Estimate**: 30-45 minutes total  
**Success Criteria**: All tests passing ✅
