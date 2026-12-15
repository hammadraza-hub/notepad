import '../local/database_helper.dart';
import '../../models/note_model.dart';

class NotesRepository {
  final DatabaseHelper _databaseHelper;

  NotesRepository({DatabaseHelper? databaseHelper})
    : _databaseHelper = databaseHelper ?? DatabaseHelper.instance;

  // Create note
  Future<int> createNote(NoteModel note) async {
    return await _databaseHelper.insertNote(note.toMap()..remove('id'));
  }

  // Get notes for current user
  Future<List<NoteModel>> getNotes(String ownerUid) async {
    final notes = await _databaseHelper.getNotes(ownerUid);

    return notes.map((note) => NoteModel.fromMap(note)).toList();
  }

  // Update note
  Future<int> updateNote(NoteModel note) async {
    if (note.id == null) {
      throw ArgumentError('Note ID is required.');
    }

    return await _databaseHelper.updateNote(
      note.id!,
      note.ownerUid,
      note.toMap()..remove('id'),
    );
  }

  // Delete note
  Future<int> deleteNote(NoteModel note) async {
    if (note.id == null) {
      throw ArgumentError('Note ID is required.');
    }

    return await _databaseHelper.deleteNote(note.id!, note.ownerUid);
  }

  // Delete all notes for a user
  Future<int> deleteAllNotes(String ownerUid) async {
    return await _databaseHelper.deleteAllNotes(ownerUid);
  }
}
