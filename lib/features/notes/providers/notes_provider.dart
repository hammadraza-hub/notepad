import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../authentication/providers/auth_provider.dart';
import '../models/note_model.dart';
import '../data/repositories/notes_repository.dart';

class NotesProvider extends ChangeNotifier {
  final NotesRepository _repository;

  NotesProvider({NotesRepository? repository})
    : _repository = repository ?? NotesRepository();

  List<NoteModel> _notes = [];

  bool _isLoading = false;
  String? _errorMessage;

  String? _currentUid;
  bool _disposed = false;

  int _loadRequestId = 0;

  List<NoteModel> get notes => List.unmodifiable(_notes);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  String? get currentUid => _currentUid;

  // Receive authentication changes
  void updateAuth(AuthProvider authProvider) {
    if (!authProvider.isInitialized || authProvider.isLoading) {
      return;
    }

    final newUid = authProvider.uid;

    // No authenticated user
    if (newUid == null) {
      if (_currentUid != null || _notes.isNotEmpty) {
        _currentUid = null;
        _loadRequestId++;

        _notes = [];
        _isLoading = false;
        _errorMessage = null;

        _notify();
      }

      return;
    }

    // Same user: no unnecessary reload
    if (_currentUid == newUid) return;

    // User changed
    _currentUid = newUid;

    _notes = [];
    _errorMessage = null;

    _loadRequestId++;

    _notify();

    loadNotes();
  }

  // Load notes for authenticated user
  Future<void> loadNotes() async {
    final uid = _currentUid;

    if (uid == null) return;

    final requestId = ++_loadRequestId;

    _isLoading = true;
    _errorMessage = null;

    _notify();

    try {
      final loadedNotes = await _repository.getNotes(uid);

      // Ignore outdated database responses
      if (_disposed || requestId != _loadRequestId || uid != _currentUid) {
        return;
      }

      _notes = loadedNotes;
      _sortNotes();
    } catch (e) {
      if (_disposed || requestId != _loadRequestId || uid != _currentUid) {
        return;
      }

      _errorMessage = 'Unable to load notes: $e';
    } finally {
      if (!_disposed && requestId == _loadRequestId && uid == _currentUid) {
        _isLoading = false;
        _notify();
      }
    }
  }

  // Create note
  Future<bool> createNote({
    required String title,
    required String content,
  }) async {
    final uid = _currentUid;

    if (uid == null) {
      _errorMessage = 'No authenticated user found.';
      _notify();
      return false;
    }

    try {
      final now = DateTime.now();

      final note = NoteModel(
        ownerUid: uid,
        title: title.trim(),
        content: content,
        createdAt: now,
        updatedAt: now,
      );

      final id = await _repository.createNote(note);

      if (_disposed || uid != _currentUid) return false;

      _notes.insert(0, note.copyWith(id: id));

      _sortNotes();

      _errorMessage = null;
      _notify();

      return true;
    } catch (e) {
      _errorMessage = 'Unable to create note: $e';
      _notify();
      return false;
    }
  }

  // Update note
  Future<bool> updateNote(NoteModel note) async {
    final uid = _currentUid;

    if (uid == null || note.ownerUid != uid || note.id == null) {
      _errorMessage = 'Unauthorized note update.';
      _notify();
      return false;
    }

    try {
      final updatedNote = note.copyWith(updatedAt: DateTime.now());

      final result = await _repository.updateNote(updatedNote);

      if (_disposed || uid != _currentUid) return false;

      if (result == 0) return false;

      final index = _notes.indexWhere((item) => item.id == note.id);

      if (index != -1) {
        _notes[index] = updatedNote;
      }

      _sortNotes();

      _errorMessage = null;
      _notify();

      return true;
    } catch (e) {
      _errorMessage = 'Unable to update note: $e';
      _notify();
      return false;
    }
  }

  // Delete note
  Future<bool> deleteNote(NoteModel note) async {
    final uid = _currentUid;

    if (uid == null || note.ownerUid != uid || note.id == null) {
      _errorMessage = 'Unauthorized note deletion.';
      _notify();
      return false;
    }

    try {
      final result = await _repository.deleteNote(note);

      if (_disposed || uid != _currentUid) return false;

      if (result == 0) return false;

      _notes.removeWhere((item) => item.id == note.id);

      _errorMessage = null;
      _notify();

      return true;
    } catch (e) {
      _errorMessage = 'Unable to delete note: $e';
      _notify();
      return false;
    }
  }

  // Pin or unpin
  Future<bool> togglePin(NoteModel note) async {
    return updateNote(note.copyWith(isPinned: !note.isPinned));
  }

  // Favorite or unfavorite
  Future<bool> toggleFavorite(NoteModel note) async {
    return updateNote(note.copyWith(isFavorite: !note.isFavorite));
  }

  // Sort pinned notes first
  void _sortNotes() {
    _notes.sort((a, b) {
      if (a.isPinned != b.isPinned) {
        return a.isPinned ? -1 : 1;
      }

      return b.updatedAt.compareTo(a.updatedAt);
    });
  }

  // Clear notes
  void clearNotes() {
    _currentUid = null;
    _loadRequestId++;

    _notes = [];
    _isLoading = false;
    _errorMessage = null;

    _notify();
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _loadRequestId++;

    super.dispose();
  }
}
