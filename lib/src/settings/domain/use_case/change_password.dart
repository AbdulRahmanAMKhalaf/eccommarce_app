import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class ChangePasswordUseCase {
  final BaseSettingsRepo baseSettingsRepo;
  ChangePasswordUseCase({required this.baseSettingsRepo});
  Future<Either<Failure, String>> call({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    return await baseSettingsRepo.changePassword(
      newPassword: newPassword,
      confirmNewPassword: confirmNewPassword,
      oldPassword: oldPassword,
    );
  }
}
