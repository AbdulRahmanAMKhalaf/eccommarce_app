import 'package:quickmind_app/src/create_note/data/model/create_note/note_model.dart';

abstract class BaseNoteDataSrc {
  Future<void> createNote(NoteModel note);
  Future<void> updateNote(NoteModel note);
  Future<bool> findNote(String id);
}
