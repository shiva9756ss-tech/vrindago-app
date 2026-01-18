# Vrindago App - Phase 1 Setup Guide

## ✅ Phase 1 Complete: Foundation Setup

Congratulations! The Vrindago app foundation has been successfully set up with all core Phase 1 features.

### What's Included in Phase 1

#### ✨ Features Implemented
1. **User Authentication**
   - Email/Password Sign Up & Login
   - Form validation with error handling
   - Firebase Authentication integration
   - Forgot Password placeholder

2. **User Profiles**
   - Profile creation on signup
   - Profile viewing and editing
   - User preferences storage
   - Saved favorites tracking

3. **App Navigation**
   - Splash Screen with animations
   - Bottom Navigation with 5 tabs
   - Routing between screens
   - Persistent navigation state

4. **Home Dashboard**
   - Welcome card with user greeting
   - Quick access grid (Temples, Rooms, Food, Info)
   - Featured places card
   - Upcoming events section

5. **Firebase Integration**
   - Real-time database (Firestore)
   - User authentication
   - Cloud storage setup
   - Security rules configured

---

## 🚀 How to Get Started

### Step 1: Prerequisites Installation

Make sure you have Flutter and Dart installed:

```bash
# Check Flutter version (should be 3.0+)
flutter --version

# Update Flutter
flutter upgrade
```

### Step 2: Firebase Project Setup

1. **Create Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Click "Create Project"
   - Project Name: `vrindago-project`
   - Enable Google Analytics (optional)
   - Region: Asia (asia-southeast1)

2. **Register Apps in Firebase**
   - Add Android app: Package name `com.vrindago.app`
   - Add iOS app: Bundle ID `com.vrindago.app`
   - Download `google-services.json` (Android)
   - Download `GoogleService-Info.plist` (iOS)

3. **Place Config Files**
   ```
   Android: android/app/google-services.json
   iOS: ios/Runner/GoogleService-Info.plist
   ```

4. **Setup Authentication**
   - Go to Authentication tab
   - Sign-in method → Email/Password → Enable
   - (Optional) Phone, Google Sign-In, Apple Sign-In

5. **Setup Firestore Database**
   - Create Firestore Database
   - Location: asia-southeast1
   - Start in **Production Mode** (apply security rules first)
   - Upload security rules from `firestore.rules`

6. **Generate Firebase Config**
   ```bash
   # In project root
   flutterfire configure --project=vrindago-project
   ```

### Step 3: Install Dependencies

```bash
# Navigate to project
cd vrindago_app

# Get all Flutter packages
flutter pub get

# Optional: Run code generation
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 4: Run the App

```bash
# For iOS
flutter run -d ios

# For Android
flutter run -d android

# For Web (testing only)
flutter run -d chrome

# To run on all connected devices
flutter run
```

### Step 5: Test the App

1. **Test Sign Up**
   - Click "Sign up" link
   - Fill in details: Name, Email, Password
   - Create account and verify
   - Auto-login to Home screen

2. **Test Login**
   - Logout from Profile tab
   - Login with test email/password
   - Verify profile data loads

3. **Test Profile**
   - Go to Profile tab
   - Edit profile (name, phone, bio)
   - Save changes
   - Verify Firestore updates

4. **Test Navigation**
   - Click each bottom nav tab
   - Verify pages load correctly
   - Test back navigation

---

## 📂 Project Structure

```
vrindago_app/
├── lib/                          # Main Flutter code
│   ├── main.dart                 # App entry point
│   ├── firebase_options.dart     # Firebase config (auto-generated)
│   ├── theme/
│   │   └── app_theme.dart        # Material 3 theme (Saffron/Green/Blue)
│   ├── features/
│   │   ├── auth/
│   │   │   └── screens/
│   │   │       ├── splash_screen.dart
│   │   │       ├── login_screen.dart
│   │   │       └── signup_screen.dart
│   │   ├── home/
│   │   │   └── screens/
│   │   │       └── home_screen.dart
│   │   └── profile/
│   │       └── screens/
│   │           └── profile_screen.dart
│   └── common/
│       ├── models/
│       │   └── user_model.dart
│       ├── services/
│       │   └── auth_service.dart
│       └── utils/
├── android/                      # Android native code
│   ├── app/build.gradle
│   ├── app/src/main/
│   │   └── AndroidManifest.xml
│   └── build.gradle
├── ios/                          # iOS native code
├── assets/
│   ├── logos/                    # Add your logo files here
│   └── images/
├── pubspec.yaml                  # Dependencies
├── firestore.rules               # Firebase security rules
├── README.md                     # Project documentation
└── SETUP_GUIDE.md               # This file
```

---

## 🔧 Key Technologies

| Technology | Purpose | Version |
|------------|---------|---------|
| Flutter | UI Framework | 3.0+ |
| Dart | Language | 3.0+ |
| Firebase Auth | User Authentication | 4.15.0 |
| Cloud Firestore | Database | 4.14.0 |
| GetX | State Management | 4.6.6 |
| Google Fonts | Typography | 6.1.0 |
| Google Maps | Location Services | 2.5.0 |
| Firebase Storage | Image/File Storage | 11.6.0 |

---

## 📱 App Theme

The app uses a spiritual theme inspired by Vrindavan:

- **Primary Color**: Saffron (`#FF9500`) - Symbol of spirituality
- **Secondary Color**: Deep Green (`#1B5E20`) - Nature & devotion
- **Tertiary Color**: Deep Blue (`#0D47A1`) - Spiritual depth
- **Font**: Google Fonts (Poppins)
- **Design System**: Material 3 (Material You)

---

## 🔐 Security Setup

### Firestore Security Rules
The app includes comprehensive Firestore security rules:

```
✅ Users can only read/update their own profiles
✅ Admins can manage all content
✅ Public read access to temples, rooms, food, services
✅ Reviews moderated (users can CRUD their own)
✅ Scam alerts only by verified admins
```

### Environment Variables
Never commit sensitive keys! Create `.env` file (ignored by git):

```
GOOGLE_MAPS_API_KEY=your_key_here
FIREBASE_API_KEY=your_key_here
```

---

## 🧪 Testing Credentials

For testing the app:

```
Email: test@vrindago.com
Password: Test@123456
```

(Create your own test account for security)

---

## 🐛 Troubleshooting

### Issue: Firebase initialization fails
**Solution:**
```bash
# Make sure firebase_options.dart is properly configured
flutterfire configure --project=vrindago-project --ios-build-config=Debug
```

### Issue: Google Maps not showing
**Solution:**
1. Add Google Maps API Key to AndroidManifest.xml
2. Update iOS Info.plist with API key
3. Enable Google Maps API in Google Cloud Console

### Issue: Authentication not working
**Solution:**
1. Check Firebase Authentication is enabled in Console
2. Verify email/password auth method is active
3. Check Firestore security rules allow user creation

### Issue: Emulator not connecting
**Solution:**
```bash
# Clear Flutter cache
flutter clean

# Rebuild
flutter pub get
flutter run
```

---

## 📊 Next Steps - Phase 2

After Phase 1 is stable, proceed to **Phase 2: Core Discovery Modules** (Weeks 4-6)

### Phase 2 Features to Build:
1. Temple Directory with filters
2. Room/Dharamshala listings
3. Food & Restaurant finder
4. Services (guides, utilities)
5. Search & filtering system

See main README.md for full 9-phase roadmap.

---

## 📚 Useful Commands

```bash
# View app logs
flutter logs

# Run with profile mode (performance analysis)
flutter run --profile

# Build release APK
flutter build apk --release

# Build for iOS
flutter build ios --release

# Format code
dart format lib/

# Analyze code
flutter analyze

# Run tests
flutter test

# Generate docs
dartdoc --output=doc
```

---

## 🔗 Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Flutter Setup](https://firebase.google.com/docs/flutter/setup)
- [GetX Documentation](https://github.com/jonataslaw/getx/wiki)
- [Material 3 Design](https://m3.material.io/)
- [Firestore Documentation](https://firebase.google.com/docs/firestore)

---

## ✉️ Support

If you encounter issues:
1. Check the troubleshooting section above
2. Review Flutter and Firebase documentation
3. Check GetX documentation for state management
4. Open an issue on GitHub with detailed error logs

---

## 📝 Development Notes

### Code Style
- Follow Dart conventions
- Use camelCase for variables and methods
- Use PascalCase for classes
- Add comments for complex logic
- Keep functions small and focused

### Git Workflow
```bash
# Create feature branch
git checkout -b feature/feature-name

# Commit changes
git commit -m "feat: add feature description"

# Push to remote
git push origin feature/feature-name
```

### Performance Tips
- Use ListView.builder for large lists
- Implement lazy loading for images
- Cache network images
- Optimize Firestore queries
- Use const constructors

---

**Created**: January 18, 2026  
**Status**: Phase 1 ✅  
**Next Phase**: Core Discovery Modules (Phase 2)

Good luck building Vrindago! 🙏✨
