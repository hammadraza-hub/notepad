import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:notepad/features/authentication/data/auth_repository.dart';
import 'package:notepad/features/authentication/models/user_model.dart';

class FakeUser implements User {
  FakeUser({
    this.uid = 'guest',
    this.isAnonymous = true,
    this.email,
    this.displayName,
    this.emailVerified = false,
  });
  @override
  final String uid;
  @override
  final bool isAnonymous;
  @override
  final String? email;
  @override
  String? displayName;
  @override
  bool emailVerified;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeCredential implements UserCredential {
  FakeCredential(this.user);
  @override
  final User user;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeAuthRepository implements AuthRepository {
  final changes = StreamController<User?>.broadcast(sync: true);
  @override
  User? currentUser;
  @override
  Stream<User?> get authStateChanges => changes.stream;
  bool failGuest = false;
  bool failProfile = false;
  bool failVerification = false;
  bool failReset = false;
  FirebaseAuthException? reloadError;
  int guestAttempts = 0;
  int loginAttempts = 0;
  String? resetEmail;
  Completer<void>? loginWait;

  @override
  Future<User> signInAsGuest() async {
    guestAttempts++;
    if (failGuest) throw FirebaseAuthException(code: 'network-request-failed');
    currentUser ??= FakeUser();
    changes.add(currentUser);
    return currentUser!;
  }

  @override
  Future<UserModel> ensureUserProfile(User user) async {
    if (failProfile) throw StateError('offline');
    return UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
      isAnonymous: user.isAnonymous,
    );
  }

  @override
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    loginAttempts++;
    await loginWait?.future;
    if (password == 'incorrect') {
      throw FirebaseAuthException(code: 'invalid-credential');
    }
    currentUser = FakeUser(
      uid: 'account',
      isAnonymous: false,
      email: email,
      displayName: 'Alex',
    );
    changes.add(currentUser);
    return FakeCredential(currentUser!);
  }

  @override
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    currentUser = FakeUser(
      uid: currentUser?.uid ?? 'account',
      isAnonymous: false,
      email: email,
    );
    changes.add(currentUser);
    return FakeCredential(currentUser!);
  }

  @override
  Future<void> updateDisplayName(String name) async {
    (currentUser as FakeUser).displayName = name;
    changes.add(currentUser);
  }

  @override
  Future<void> sendVerificationEmail() async {
    if (failVerification) {
      throw FirebaseAuthException(code: 'network-request-failed');
    }
  }

  @override
  Future<void> signOut() async {
    currentUser = null;
    changes.add(null);
  }

  @override
  Future<void> resetPassword({required String email}) async {
    if (failReset) throw FirebaseAuthException(code: 'network-request-failed');
    resetEmail = email;
  }

  @override
  Future<User?> reloadUser() async {
    if (reloadError != null) throw reloadError!;
    return currentUser;
  }

  @override
  Future<UserModel> updateProfile({
    required String displayName,
    required String bio,
  }) async {
    await updateDisplayName(displayName);
    return UserModel(
      uid: currentUser!.uid,
      displayName: displayName,
      email: currentUser!.email ?? '',
      bio: bio,
    );
  }

  @override
  Future<void> reauthenticate(String password) async {}
  @override
  Future<void> deleteAccount() async => signOut();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
