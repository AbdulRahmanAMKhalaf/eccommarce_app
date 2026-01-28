import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class DeleteAccountUseCase {
  final BaseSettingsRepo baseSettingsRepo;

  const DeleteAccountUseCase({required this.baseSettingsRepo});
  Future<Either<Failure, String>> call() async {
    return await baseSettingsRepo.deleteAccount();
  }
}
