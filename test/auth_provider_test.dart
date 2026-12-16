import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuthException;

import 'package:flutter_test/flutter_test.dart';
import 'package:notepad/features/authentication/providers/auth_provider.dart';
import 'package:notepad/features/authentication/auth_validation.dart';

import 'support/fake_auth_repository.dart';

void main() {
  late FakeAuthRepository repository;
  late AuthProvider auth;
  setUp(() {
    repository = FakeAuthRepository();
    auth = AuthProvider(authRepository: repository);
  });
  tearDown(() async {
    auth.dispose();
    await repository.changes.close();
  });

  test(
    'failed startup can retry while the auth subscription stays active',
    () async {
      repository.failGuest = true;
      await auth.initialize();
      expect(auth.isInitialized, false);
      expect(auth.isLoading, false);
      repository.failGuest = false;
      await auth.initialize();
      expect(auth.isGuest, true);
      expect(repository.guestAttempts, 2);
    },
  );
  test(
    'profile failure preserves a successful login and offers retry',
    () async {
      repository.failProfile = true;
      expect(
        await auth.signIn(email: 'alex@example.com', password: 'password'),
        true,
      );
      expect(auth.isRegistered, true);
      expect(auth.isProfileSyncPending, true);
      repository.failProfile = false;
      await auth.retryProfileSync();
      expect(auth.isProfileSyncPending, false);
      expect(auth.profile?.uid, 'account');
    },
  );
  test(
    'registration retains guest uid and tolerates a failed verification email',
    () async {
      await auth.initialize();
      final uid = auth.uid;
      repository.failVerification = true;
      expect(
        await auth.signUp(
          email: 'alex@example.com',
          password: 'password',
          displayName: 'Alex',
        ),
        true,
      );
      expect(auth.uid, uid);
      expect(auth.isRegistered, true);
      expect(auth.notice, contains('Resend'));
    },
  );
  test(
    'a second sign-in is blocked while the first request is pending',
    () async {
      repository.loginWait = Completer<void>();
      final first = auth.signIn(
        email: 'alex@example.com',
        password: 'password',
      );
      expect(
        await auth.signIn(email: 'alex@example.com', password: 'password'),
        false,
      );
      repository.loginWait!.complete();
      expect(await first, true);
      expect(repository.loginAttempts, 1);
    },
  );
  test(
    'logout clears the profile and does not silently create a new guest',
    () async {
      await auth.initialize();
      expect(await auth.signOut(), true);
      expect(auth.uid, null);
      expect(auth.profile, null);
      expect(repository.guestAttempts, 1);
    },
  );
  test('wrong credentials retain the guest session', () async {
    await auth.initialize();
    expect(
      await auth.signIn(email: 'alex@example.com', password: 'incorrect'),
      false,
    );
    expect(auth.isGuest, true);
    expect(auth.errorMessage, contains('password'));
  });
  test('profile edits persist through the repository', () async {
    await auth.initialize();
    expect(await auth.saveProfile(displayName: 'Ali', bio: 'My ideas'), true);
    expect(auth.profile?.bio, 'My ideas');
    expect(auth.displayName, 'Ali');
  });
  test('disabled saved sessions are cleared at startup', () async {
    repository.currentUser = FakeUser(uid: 'disabled', isAnonymous: false);
    repository.reloadError = FirebaseAuthException(code: 'user-disabled');
    await auth.initialize();
    expect(auth.uid, null);
    expect(repository.currentUser, null);
    expect(auth.errorMessage, contains('disabled'));
  });

  test('network failure preserves a saved session for offline use', () async {
    repository.currentUser = FakeUser(uid: 'saved', isAnonymous: false);
    repository.reloadError = FirebaseAuthException(
      code: 'network-request-failed',
    );
    await auth.initialize();
    expect(auth.uid, 'saved');
    expect(auth.isInitialized, true);
  });

  test('registration rejects mismatches and invalid email', () {
    expect(validateEmail('bad@'), isNotNull);
    expect(validateEmail('name@example.com'), isNull);
    expect(
      validateRegistration(
        name: 'Alex',
        email: 'alex@example.com',
        password: 'password',
        confirmation: 'different',
        acceptedTerms: true,
      ),
      contains('match'),
    );
  });
}
