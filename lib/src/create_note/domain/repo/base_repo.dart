import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';

abstract class NoteBaseRepo {
  Future<Either<Failure, void>> createNote(NoteEntity note);
  Future<Either<Failure, void>> updateNote(NoteEntity note);
  Future<Either<Failure, bool>> findNote(String id);
}
