import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  // Current authenticated user
  User? get currentUser => _auth.currentUser;

  // Authentication state stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Check whether current user is a guest
  bool get isGuest => _auth.currentUser?.isAnonymous ?? false;

  // Check whether current user is registered
  bool get isRegistered =>
      _auth.currentUser != null && !_auth.currentUser!.isAnonymous;

  // --------------------------------------------------
  // 1. AUTOMATIC GUEST SIGN IN
  // --------------------------------------------------

  Future<User> signInAsGuest() async {
    // Reuse existing Firebase session
    final existingUser = _auth.currentUser;

    if (existingUser != null) {
      await ensureUserProfile(existingUser);
      return existingUser;
    }

    // Create new anonymous Firebase account
    final credential = await _auth.signInAnonymously();

    final user = credential.user;

    if (user == null) {
      throw Exception('Guest session creation failed.');
    }

    // Create Firestore profile
    await ensureUserProfile(user);

    return user;
  }

  // --------------------------------------------------
  // 2. LINK GUEST ACCOUNT TO EMAIL/PASSWORD
  // --------------------------------------------------

  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final user = _auth.currentUser;

    if (user == null || !user.isAnonymous) {
      throw Exception('Please start with a guest account before registering.');
    }

    final credential = EmailAuthProvider.credential(
      email: email.trim(),
      password: password,
    );

    // IMPORTANT: Preserve the existing guest UID
    final result = await user.linkWithCredential(credential);

    final linkedUser = result.user;

    if (linkedUser == null) {
      throw Exception('Account linking failed.');
    }

    await linkedUser.updateDisplayName(displayName.trim());

    await linkedUser.reload();

    final updatedUser = _auth.currentUser!;

    // Keep existing profile and update account information
    await ensureUserProfile(updatedUser);

    // Send verification email
    await updatedUser.sendEmailVerification();

    return result;
  }

  // --------------------------------------------------
  // 3. SIGN IN EXISTING REGISTERED ACCOUNT
  // --------------------------------------------------

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;

    if (user != null) {
      await ensureUserProfile(user);
    }

    return credential;
  }

  // --------------------------------------------------
  // 4. SIGN OUT
  // --------------------------------------------------

  Future<void> signOut() async {
    await _auth.signOut();
  }

  // --------------------------------------------------
  // 5. PASSWORD RESET
  // --------------------------------------------------

  Future<void> resetPassword({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  // --------------------------------------------------
  // 6. EMAIL VERIFICATION
  // --------------------------------------------------

  Future<void> sendVerificationEmail() async {
    final user = _auth.currentUser;

    if (user == null || user.isAnonymous) {
      throw Exception('No registered account found.');
    }

    if (user.emailVerified) {
      return;
    }

    await user.sendEmailVerification();
  }

  // Refresh verification status
  Future<User?> reloadUser() async {
    await _auth.currentUser?.reload();

    return _auth.currentUser;
  }

  // --------------------------------------------------
  // 7. CREATE OR UPDATE FIRESTORE USER PROFILE
  // --------------------------------------------------

  Future<UserModel> ensureUserProfile(User user) async {
    final currentUser = _auth.currentUser;

    if (currentUser == null || currentUser.uid != user.uid) {
      throw Exception('Unauthorized profile operation.');
    }

    final userRef = _firestore.collection('users').doc(user.uid);

    final snapshot = await userRef.get();

    final profile = UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
      photoUrl: user.photoURL,
      isAnonymous: user.isAnonymous,
    );

    final Map<String, dynamic> profileData = {
      'uid': user.uid,
      'email': user.email ?? '',
      'displayName': user.displayName ?? '',
      'photoUrl': user.photoURL,
      'isAnonymous': user.isAnonymous,
      'updatedAt': FieldValue.serverTimestamp(),
      'lastSignInAt': FieldValue.serverTimestamp(),
    };

    // Only create the creation timestamp for new profiles
    if (!snapshot.exists) {
      profileData['createdAt'] = FieldValue.serverTimestamp();

      profileData['preferences'] = {
        'theme': 'system',
        'notificationsEnabled': true,
      };
    }

    await userRef.set(profileData, SetOptions(merge: true));

    return profile;
  }

  // --------------------------------------------------
  // 8. GET USER PROFILE
  // --------------------------------------------------

  Future<UserModel?> getUserProfile(String uid) async {
    final user = _auth.currentUser;

    if (user == null || user.uid != uid) {
      throw Exception('Unauthorized profile access.');
    }

    final snapshot = await _firestore.collection('users').doc(uid).get();

    if (!snapshot.exists) return null;

    return UserModel.fromMap(snapshot.data()!, uid);
  }
}
