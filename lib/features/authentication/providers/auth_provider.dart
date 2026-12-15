import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthProvider({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository();

  User? _user;

  bool _isLoading = true;
  bool _isInitialized = false;
  bool _isProfileSyncPending = false;

  String? _errorMessage;

  StreamSubscription<User?>? _authSubscription;

  bool _disposed = false;

  // Getters
  User? get user => _user;

  String? get uid => _user?.uid;

  bool get isLoading => _isLoading;

  bool get isInitialized => _isInitialized;

  bool get isGuest => _user?.isAnonymous ?? false;

  bool get isRegistered => _user != null && !_user!.isAnonymous;

  bool get isProfileSyncPending => _isProfileSyncPending;

  String? get errorMessage => _errorMessage;

  // Initialize authentication
  Future<void> initialize() async {
    if (_isInitialized || _authSubscription != null) return;

    _isLoading = true;
    _errorMessage = null;
    _notify();

    // Listen first to avoid missing authentication changes
    // while guest authentication is initializing.
    _authSubscription = _authRepository.authStateChanges.listen(
      _handleAuthChange,
      onError: (Object error) {
        _errorMessage = _getErrorMessage(error);
        _isLoading = false;
        _notify();
      },
    );

    try {
      final user = await _authRepository.signInAsGuest();

      if (_disposed) return;

      _user = user;
      _isInitialized = true;
      _isProfileSyncPending = false;
      _isLoading = false;
      _errorMessage = null;

      _notify();
    } catch (e) {
      if (_disposed) return;

      _user = _authRepository.currentUser;

      _isInitialized = _user != null;
      _isProfileSyncPending = _user != null;
      _isLoading = false;

      _errorMessage = _getErrorMessage(e);

      _notify();
    }
  }

  // Handle Firebase authentication changes
  void _handleAuthChange(User? user) {
    if (_disposed) return;

    _user = user;
    _isInitialized = true;
    _isLoading = false;

    // Authentication state changed.
    // Profile synchronization can be retried separately.
    _isProfileSyncPending = false;
    _errorMessage = null;

    _notify();
  }

  // Refresh Firebase user
  Future<void> refreshUser() async {
    try {
      _user = await _authRepository.reloadUser();
      _notify();
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      _notify();
    }
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    _notify();
  }

  // Safe notification
  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  // Error handling
  String _getErrorMessage(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'network-request-failed':
          return 'Please check your internet connection.';

        case 'operation-not-allowed':
          return 'Anonymous authentication is not enabled.';

        case 'too-many-requests':
          return 'Too many attempts. Please try again later.';

        case 'user-disabled':
          return 'This account has been disabled.';

        default:
          return error.message ?? 'Authentication failed.';
      }
    }

    return error.toString();
  }

  @override
  void dispose() {
    _disposed = true;
    _authSubscription?.cancel();
    super.dispose();
  }
}
