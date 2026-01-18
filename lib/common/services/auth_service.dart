import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart' as ffs;
import 'package:get/get.dart';
import '../models/user_model.dart';

class AuthService extends GetxService {
  final firebaseAuth = fb.FirebaseAuth.instance;
  final firebaseFirestore = ffs.FirebaseFirestore.instance;

  final Rx<User?> currentUser = Rx<User?>(null);
  final RxBool isLoggedIn = false.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  Future<AuthService> init() async {
    firebaseAuth.authStateChanges().listen(_handleAuthChange);
    isLoggedIn.value = firebaseAuth.currentUser != null;
    return this;
  }

  // Handle authentication state changes
  void _handleAuthChange(fb.User? firebaseUser) async {
    if (firebaseUser == null) {
      currentUser.value = null;
    } else {
      await _fetchUserData(firebaseUser.uid);
    }
  }

  // Fetch user data from Firestore
  Future<void> _fetchUserData(String uid) async {
    try {
      final doc = await firebaseFirestore.collection('users').doc(uid).get();
      if (doc.exists) {
        currentUser.value = User.fromMap(doc.data() as Map<String, dynamic>);
      }
    } catch (e) {
      errorMessage.value = 'Error fetching user data: $e';
    }
  }

  // Sign up with email and password
  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Create Firebase Auth user
      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Create user document in Firestore
      final user = User(
        id: userCredential.user!.uid,
        email: email,
        name: name,
        createdAt: DateTime.now(),
        preferences: {
          'language': 'en',
          'notifications': true,
          'theme': 'light',
        },
      );

      await firebaseFirestore
          .collection(
            'users',
          )
          .doc(user.id)
          .set(user.toMap());
      currentUser.value = user;

      isLoading.value = false;
      return true;
    } on fb.FirebaseAuthException catch (e) {
      errorMessage.value = _handleAuthException(e);
      isLoading.value = false;
      return false;
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred: $e';
      isLoading.value = false;
      return false;
    }
  }

  // Sign in with email and password
  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      isLoading.value = false;
      return true;
    } on fb.FirebaseAuthException catch (e) {
      errorMessage.value = _handleAuthException(e);
      isLoading.value = false;
      return false;
    } catch (e) {
      errorMessage.value = 'An unexpected error occurred: $e';
      isLoading.value = false;
      return false;
    }
  }

  // Sign in with phone number
  Future<bool> signInWithPhone({required String phoneNumber}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      // This is a placeholder - implement full phone auth flow
      isLoading.value = false;
      return true;
    } catch (e) {
      errorMessage.value = 'Error signing in with phone: $e';
      isLoading.value = false;
      return false;
    }
  }

  // Update user profile
  Future<bool> updateUserProfile({
    required String uid,
    String? name,
    String? phone,
    String? bio,
    String? profileImageUrl,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final updateData = <String, dynamic>{};
      if (name != null) updateData['name'] = name;
      if (phone != null) updateData['phone'] = phone;
      if (bio != null) updateData['bio'] = bio;
      if (profileImageUrl != null) {
        updateData['profileImageUrl'] = profileImageUrl;
      }
      updateData['lastUpdated'] = DateTime.now().toIso8601String();

      await firebaseFirestore.collection('users').doc(uid).update(updateData);

      // Update local user
      if (currentUser.value != null) {
        currentUser.value = currentUser.value!.copyWith(
          name: name ?? currentUser.value!.name,
          phone: phone ?? currentUser.value!.phone,
          bio: bio ?? currentUser.value!.bio,
          profileImageUrl:
              profileImageUrl ?? currentUser.value!.profileImageUrl,
          lastUpdated: DateTime.now(),
        );
      }

      isLoading.value = false;
      return true;
    } catch (e) {
      errorMessage.value = 'Error updating profile: $e';
      isLoading.value = false;
      return false;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await firebaseAuth.signOut();
      currentUser.value = null;
      isLoggedIn.value = false;
      isLoading.value = false;
    } catch (e) {
      errorMessage.value = 'Error signing out: $e';
      isLoading.value = false;
    }
  }

  // Get current user
  User? getCurrentUser() {
    return currentUser.value;
  }

  // Check if user is logged in
  bool isUserLoggedIn() {
    return firebaseAuth.currentUser != null;
  }

  // Handle Firebase Auth exceptions
  String _handleAuthException(fb.FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'Password is too weak. Please use a stronger password.';
      case 'email-already-in-use':
        return 'Email is already in use. Please use a different email.';
      case 'invalid-email':
        return 'Email is invalid. Please enter a valid email.';
      case 'user-disabled':
        return 'User account has been disabled.';
      case 'user-not-found':
        return 'User not found. Please check your email.';
      case 'wrong-password':
        return 'Wrong password. Please try again.';
      case 'too-many-requests':
        return 'Too many login attempts. Please try again later.';
      default:
        return 'Authentication error: ${e.message}';
    }
  }
}
