import 'package:dartz/dartz.dart';
import 'package:quickmind_app/core/failure/failure.dart';
import 'package:quickmind_app/src/create_note/data/data_src/base_note_data_src.dart';
import 'package:quickmind_app/src/create_note/data/model/create_note/note_model.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';
import 'package:quickmind_app/src/create_note/domain/repo/base_repo.dart';

class NoteRepo implements NoteBaseRepo {
  final BaseNoteDataSrc baseNoteDataSrc;

  NoteRepo(this.baseNoteDataSrc);

  @override
  Future<Either<Failure, void>> createNote(NoteEntity note) async {
    try {
      await baseNoteDataSrc.createNote(NoteModel.fromEntity(note));
      return const Right(null);
    } on FirebaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateNote(NoteEntity note) async {
    try {
      await baseNoteDataSrc.updateNote(NoteModel.fromEntity(note));
      return const Right(null);
    } on FirebaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> findNote(String id) async {
    try {
      final result = await baseNoteDataSrc.findNote(id);
      return Right(result);
    } on FirebaseFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
