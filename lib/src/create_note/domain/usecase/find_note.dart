import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/create_note/domain/repo/base_repo.dart';

class FindNoteUseCase {
  final NoteBaseRepo noteBaseRepo;

  FindNoteUseCase({required this.noteBaseRepo});

  Future<Either<Failure, bool>> call(String id) async {
    return await noteBaseRepo.findNote(id);
  }
}
