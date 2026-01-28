import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';
import 'package:quickmind_app/src/create_note/domain/repo/base_repo.dart';

class UpdateNoteUseCase {
  final NoteBaseRepo noteBaseRepo;

  UpdateNoteUseCase({required this.noteBaseRepo});

  Future<Either<Failure, void>> call(NoteEntity note) async {
    return await noteBaseRepo.updateNote(note);
  }
}
