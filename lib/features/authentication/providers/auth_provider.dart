import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_functions/cloud_functions.dart';

import '../data/auth_repository.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthRepository? authRepository})
    : _repository = authRepository ?? AuthRepository();

  final AuthRepository _repository;
  StreamSubscription<User?>? _subscription;
  User? _user;
  UserModel? _profile;
  bool _isLoading = true;
  bool _isInitialized = false;
  bool _isBusy = false;
  bool _disposed = false;
  bool _isProfileSyncPending = false;
  String? _errorMessage;
  String? _notice;
  int _sessionRevision = 0;

  User? get user => _user;
  UserModel? get profile => _profile;
  String? get uid => _user?.uid;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  bool get isBusy => _isBusy;
  bool get isGuest => _user?.isAnonymous ?? false;
  bool get isRegistered => _user != null && !isGuest;
  bool get isProfileSyncPending => _isProfileSyncPending;
  String? get errorMessage => _errorMessage;
  String? get notice => _notice;
  String get displayName => _user?.displayName?.trim().isNotEmpty == true
      ? _user!.displayName!
      : 'Guest';

  Future<void> initialize() async {
    if (_isBusy || (_isInitialized && _user != null)) return;
    _isLoading = true;
    _subscription ??= _repository.authStateChanges.listen(
      _handleUser,
      onError: (Object error) {
        _errorMessage = _message(error);
        _isLoading = false;
        _notify();
      },
    );
    await _run(() async {
      if (_repository.currentUser != null) {
        try {
          await _repository.reloadUser();
        } on FirebaseAuthException catch (error) {
          if ([
            'user-disabled',
            'user-token-expired',
            'user-not-found',
          ].contains(error.code)) {
            await _repository.signOut();
            _handleUser(null);
            rethrow;
          }
          _notice =
              'Using your saved session. Connect to refresh account status.';
        }
      }
      _handleUser(await _repository.signInAsGuest());
      await _syncProfile();
    });
    _isLoading = false;
    _isInitialized = _user != null;
    _notify();
  }

  void _handleUser(User? user) {
    if (_disposed) return;
    if (_user?.uid != user?.uid) {
      _sessionRevision++;
      _profile = null;
      _isProfileSyncPending = user != null;
      _notice = null;
    }
    _user = user;
    _notify();
  }

  Future<void> _syncProfile() async {
    final user = _user;
    if (user == null) return;
    final revision = _sessionRevision;
    try {
      final profile = await _repository
          .ensureUserProfile(user)
          .timeout(const Duration(seconds: 15));
      if (_disposed || revision != _sessionRevision) return;
      _profile = profile;
      _isProfileSyncPending = false;
    } catch (_) {
      if (_disposed || revision != _sessionRevision) return;
      _isProfileSyncPending = true;
      _notice =
          'You are signed in. Profile sync is pending. Retry when connected.';
    }
    _notify();
  }

  Future<bool> signIn({required String email, required String password}) =>
      _run(() async {
        await _repository.signIn(email: email, password: password);
        _handleUser(_repository.currentUser);
        _isInitialized = true;
        await _syncProfile();
      });

  Future<bool> signUp({
    required String email,
    required String password,
    required String displayName,
  }) => _run(() async {
    await _repository.signUp(
      email: email,
      password: password,
      displayName: displayName,
    );
    _handleUser(_repository.currentUser);
    _isInitialized = true;
    // Auth creation has already succeeded. Follow-up failures must not prompt
    // the user to register the same email again.
    try {
      await _repository.updateDisplayName(displayName);
      _handleUser(_repository.currentUser);
    } catch (_) {
      _notice = 'Account created. Update your name from Edit Profile.';
    }
    await _syncProfile();
    try {
      await _repository.sendVerificationEmail();
    } catch (_) {
      _notice =
          'Account created. Resend the verification email from Edit Profile.';
    }
  });

  Future<bool> continueAsGuest() => _run(() async {
    _handleUser(await _repository.signInAsGuest());
    _isInitialized = true;
    await _syncProfile();
  });

  Future<bool> signOut() => _run(() async {
    await _repository.signOut();
    _handleUser(null);
    _isInitialized = true;
  });

  Future<bool> resetPassword(String email) =>
      _run(() => _repository.resetPassword(email: email));
  Future<bool> sendVerificationEmail() =>
      _run(_repository.sendVerificationEmail);
  Future<bool> retryProfileSync() => _run(_syncProfile);

  Future<bool> refreshUser() => _run(() async {
    try {
      _handleUser(await _repository.reloadUser());
      await _syncProfile();
    } on FirebaseAuthException catch (error) {
      if ([
        'user-disabled',
        'user-token-expired',
        'user-not-found',
      ].contains(error.code)) {
        await _repository.signOut();
        _handleUser(null);
      }
      rethrow;
    }
  });

  Future<bool> saveProfile({
    required String displayName,
    required String bio,
  }) => _run(() async {
    final revision = _sessionRevision;
    final profile = await _repository.updateProfile(
      displayName: displayName,
      bio: bio,
    );
    if (_disposed || revision != _sessionRevision) return;
    _profile = profile;
    _user = _repository.currentUser;
    _isProfileSyncPending = false;
  });

  Future<bool> changeEmail(String email, String password) => _run(() async {
    await _repository.reauthenticate(password);
    await _repository.requestEmailChange(email);
  });

  Future<bool> deleteAccount(String password) => _run(() async {
    await _repository.reauthenticate(password);
    await _repository.deleteAccount();
    _handleUser(null);
    _isInitialized = true;
  });

  Future<bool> _run(Future<void> Function() operation) async {
    if (_isBusy || _disposed) return false;
    _isBusy = true;
    _errorMessage = null;
    _notice = null;
    _notify();
    try {
      await operation();
      return !_disposed;
    } catch (error) {
      _errorMessage = _message(error);
      return false;
    } finally {
      _isBusy = false;
      _notify();
    }
  }

  void clearError() {
    _errorMessage = null;
    _notice = null;
    _notify();
  }

  String _message(Object error) {
    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'invalid-credential' ||
        'wrong-password' ||
        'invalid-login-credentials' => 'Check your email and password.',
        'email-already-in-use' || 'credential-already-in-use' =>
          'This email already has an account. Use Log In.',
        'invalid-email' => 'Enter a valid email address.',
        'weak-password' =>
          'Choose a stronger password with at least 6 characters.',
        'network-request-failed' =>
          'Check your internet connection and try again.',
        'too-many-requests' => 'Too many attempts. Please try again later.',
        'operation-not-allowed' =>
          'This sign-in method needs to be enabled in Firebase.',
        'requires-recent-login' =>
          'Sign in again before changing this account.',
        'user-disabled' => 'This account has been disabled.',
        'user-not-found' ||
        'user-token-expired' => 'Your session has expired. Sign in again.',
        _ => error.message ?? 'Authentication failed. Please try again.',
      };
    }
    if (error is FirebaseFunctionsException) {
      return error.message ?? 'Account cleanup failed. Please retry.';
    }
    return 'Could not complete the request. Check your connection and try again.';
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _subscription?.cancel();
    super.dispose();
  }
}
