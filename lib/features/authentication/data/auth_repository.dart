import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthRepository {
  AuthRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
    FirebaseFunctions? functions,
  }) : _auth = auth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance,
       _functions = functions ?? FirebaseFunctions.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final FirebaseFunctions _functions;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.userChanges();
  bool get isGuest => currentUser?.isAnonymous ?? false;
  bool get isRegistered => currentUser != null && !isGuest;

  Future<User> signInAsGuest() async {
    return currentUser ?? (await _auth.signInAnonymously()).user!;
  }

  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final user = currentUser;
    if (user != null && !user.isAnonymous) {
      throw FirebaseAuthException(
        code: 'already-signed-in',
        message: 'Sign out before creating another account.',
      );
    }
    final credential = EmailAuthProvider.credential(
      email: email.trim(),
      password: password,
    );
    // Linking retains the guest UID and ownership of existing notes.
    final result = user == null
        ? await _auth.createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          )
        : await user.linkWithCredential(credential);
    return result;
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() => _auth.signOut();
  Future<void> resetPassword({required String email}) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  Future<void> sendVerificationEmail() async {
    final user = _requireUser();
    if (user.isAnonymous) {
      throw FirebaseAuthException(
        code: 'guest-account',
        message: 'Create an account first.',
      );
    }
    if (!user.emailVerified) await user.sendEmailVerification();
  }

  Future<User?> reloadUser() async {
    await currentUser?.reload();
    await currentUser?.getIdToken(true);
    return currentUser;
  }

  User _requireUser() {
    final user = currentUser;
    if (user == null) throw FirebaseAuthException(code: 'user-token-expired');
    return user;
  }

  Future<UserModel> ensureUserProfile(User user) async {
    if (_requireUser().uid != user.uid) {
      throw FirebaseAuthException(code: 'user-mismatch');
    }
    final ref = _firestore.collection('users').doc(user.uid);
    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(ref);
      final data = <String, dynamic>{
        'uid': user.uid,
        'email': user.email ?? '',
        'displayName': user.displayName ?? '',
        'photoUrl': user.photoURL,
        'isAnonymous': user.isAnonymous,
        'updatedAt': FieldValue.serverTimestamp(),
        'lastSignInAt': FieldValue.serverTimestamp(),
      };
      if (!snapshot.exists) {
        data.addAll({
          'createdAt': FieldValue.serverTimestamp(),
          'bio': '',
          'preferences': {'theme': 'system', 'notificationsEnabled': true},
        });
      }
      transaction.set(ref, data, SetOptions(merge: true));
    });
    return (await getUserProfile(user.uid))!;
  }

  Future<UserModel?> getUserProfile(String uid) async {
    if (_requireUser().uid != uid) {
      throw FirebaseAuthException(code: 'user-mismatch');
    }
    final snapshot = await _firestore.collection('users').doc(uid).get();
    return snapshot.exists ? UserModel.fromMap(snapshot.data()!, uid) : null;
  }

  Future<void> updateDisplayName(String name) =>
      _requireUser().updateDisplayName(name.trim());

  Future<UserModel> updateProfile({
    required String displayName,
    required String bio,
  }) async {
    final user = _requireUser();
    await user.updateDisplayName(displayName.trim());
    await ensureUserProfile(_requireUser());
    await _firestore.collection('users').doc(user.uid).update({
      'bio': bio.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return (await getUserProfile(user.uid))!;
  }

  Future<void> requestEmailChange(String email) =>
      _requireUser().verifyBeforeUpdateEmail(email.trim());

  Future<void> reauthenticate(String password) async {
    final user = _requireUser();
    if (user.isAnonymous) return;
    await user.reauthenticateWithCredential(
      EmailAuthProvider.credential(email: user.email!, password: password),
    );
  }

  Future<void> deleteAccount() async {
    _requireUser();
    await _functions
        .httpsCallable(
          'deleteAccount',
          options: HttpsCallableOptions(timeout: const Duration(minutes: 9)),
        )
        .call();
    await _auth.signOut();
  }
}
