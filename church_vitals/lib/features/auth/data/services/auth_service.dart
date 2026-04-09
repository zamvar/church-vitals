import 'package:church_vitals/features/auth/data/models/user_profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

/// Handles Google Sign-In via Firebase Auth.
/// Requires [google-services.json] and [GoogleService-Info.plist] to be
/// configured by the user before this will produce real credentials.
@singleton
class AuthService {
  AuthService(this._firebaseAuth, this._googleSignIn, this._firestore);

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FirebaseFirestore _firestore;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  User? get currentUser => _firebaseAuth.currentUser;

  Future<UserCredential?> signInWithGoogle() async {
    UserCredential userCredential;

    if (kIsWeb) {
      // On Web, Google Identity Services aggressively restricts programmatic sign-ins
      // to force their iframe renderButton(). Since we're using Firebase, we can cleanly
      // bypass this using the Firebase Auth native popup provider.
      final googleProvider = GoogleAuthProvider()
        // Force explicit account selection to match native behavior
        ..setCustomParameters({'prompt': 'select_account'});
      userCredential = await _firebaseAuth.signInWithPopup(googleProvider);
    } else {
      // Native (iOS/Android/macOS) flow using standard _googleSignIn
      final account = await _googleSignIn.authenticate();

      final auth = account.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: auth.idToken,
      );

      userCredential = await _firebaseAuth.signInWithCredential(credential);
    }
    await _ensureUserProfileSync(userCredential.user);
    return userCredential;
  }

  Future<void> _ensureUserProfileSync(User? user) async {
    if (user == null) return;

    final docRef = _firestore.collection('users').doc(user.uid);
    final docSnap = await docRef.get();

    if (!docSnap.exists) {
      final userProfile = UserProfile(
        uid: user.uid,
        email: user.email ?? 'unknown@example.com',
        role:
            'pastor', // Default role for all new sign-ups. Admins must elevate manually.
        // If they are a pastor, an admin will assign their churchId later via the admin dashboard
      );

      await docRef.set(userProfile.toJson());
    }
  }

  Future<void> signOut() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
    ]);
  }
}
