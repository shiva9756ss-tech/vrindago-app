# Vrindago - Spiritual Travel Companion

A comprehensive Flutter mobile app for devotees and tourists visiting Vrindavan, India. Vrindago provides all essential travel, stay, food, temple, and local services information in one trusted platform.

## 🌸 Features (Phase 1)

### Core Features
- ✅ User Authentication (Email/Password, OTP, Social Login)
- ✅ User Profiles with Preferences
- ✅ Home Dashboard with Quick Access
- ✅ Firebase Integration for Backend

### Coming Soon (Phase 2-9)
- 🏛️ Temple Directory with Aarti/Darshan Timings
- 🏨 Room & Dharamshala Listings
- 🍽️ Food & Prasadam Finder
- 👥 Local Guides & Services
- ⭐ Reviews & Ratings System
- ⚠️ Scam Alerts
- 🗺️ Maps Integration
- 🎵 Devotional Content (Bhajans, Spiritual Guides)
- 📅 Events & Festivals Calendar
- 💬 Push Notifications

## 🛠️ Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Auth, Firestore, Storage)
- **State Management**: GetX
- **UI Framework**: Material 3
- **HTTP Client**: Dio
- **Maps**: Google Maps Flutter
- **Video**: YouTube Player Flutter

## 📦 Project Structure

```
vrindago_app/
├── lib/
│   ├── main.dart
│   ├── firebase_options.dart
│   ├── features/
│   │   ├── auth/
│   │   │   └── screens/
│   │   │       ├── splash_screen.dart
│   │   │       ├── login_screen.dart
│   │   │       └── signup_screen.dart
│   │   ├── home/
│   │   │   └── screens/
│   │   │       └── home_screen.dart
│   │   ├── profile/
│   │   │   └── screens/
│   │   │       └── profile_screen.dart
│   │   └── [other features coming soon]
│   ├── common/
│   │   ├── models/
│   │   │   └── user_model.dart
│   │   ├── services/
│   │   │   └── auth_service.dart
│   │   ├── repositories/
│   │   ├── widgets/
│   │   └── utils/
│   └── theme/
│       └── app_theme.dart
├── assets/
│   ├── logos/
│   └── images/
├── pubspec.yaml
└── README.md
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart 3.0+
- Firebase Project (set up via Firebase Console)

### Installation

1. **Clone the repository**
   ```bash
   cd vrindago_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   ```bash
   flutterfire configure --project=your-firebase-project-id
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔑 Firebase Setup

### 1. Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project named `vrindago-project`
3. Enable Google Analytics (optional)

### 2. Set Up Authentication
- Enable Email/Password authentication
- Enable Phone authentication (optional)
- Enable Google Sign-In
- Enable Apple Sign-In

### 3. Set Up Firestore Database
- Create a new Firestore database in production mode
- Set location to `asia-southeast1` (closest to India)
- Configure security rules (see `firestore.rules`)

### 4. Set Up Storage
- Create Firebase Storage bucket
- Set appropriate CORS and security rules

### 5. Get Firebase Credentials
```bash
flutterfire configure
```

This will automatically update `firebase_options.dart`.

## 📱 Running the App

### Development
```bash
flutter run -d chrome  # Web
flutter run           # iOS/Android
```

### Build for Production
```bash
flutter build ios
flutter build apk
flutter build appbundle
```

## 📚 Development Workflow

### Phase-Based Development
The app is built in 9 phases:

| Phase | Duration | Focus |
|-------|----------|-------|
| 1 | Weeks 1-3 | Foundation (Auth, Profiles, Navigation) |
| 2 | Weeks 4-6 | Core Discovery (Temples, Rooms, Food, Services) |
| 3 | Weeks 7-8 | Content & Interactivity (Reviews, Alerts, Wishlist) |
| 4 | Week 9 | Maps & Location Integration |
| 5 | Week 10 | Devotional Content (Bhajans, Guides, Reels) |
| 6 | Week 11 | Events & Calendar |
| 7 | Weeks 12-13 | Backend Infrastructure (Cloud Functions, Admin) |
| 8 | Weeks 14-15 | Polish & Testing |
| 9 | Week 16 | Deployment & Marketing |

### Adding New Features

1. Create feature folder in `lib/features/`
2. Add screens, controllers, models
3. Update main navigation
4. Test thoroughly

## 🔒 Security

- All sensitive data stored in Firestore with security rules
- Authentication tokens managed by Firebase
- No hardcoded API keys or secrets
- All communications over HTTPS

## 🤝 Contributing

1. Create a new branch for your feature
2. Follow the existing code structure
3. Test your changes
4. Submit a pull request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Team

- **Developer**: Solo (with AI assistance)
- **Designer**: TBD
- **DevOps**: Firebase

## 📞 Support

For issues, questions, or feature requests, please open an issue on GitHub.

## 🙏 Acknowledgments

- Flutter Team
- Firebase Community
- Vrindavan Tourism Board

---

**Status**: Phase 1 Complete ✅  
**Next**: Phase 2 - Core Discovery Modules  
**Last Updated**: January 18, 2026
