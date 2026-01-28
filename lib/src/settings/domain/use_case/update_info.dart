import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class UpdateInfoUseCase {
  final BaseSettingsRepo baseSettingsRepo;
  UpdateInfoUseCase({required this.baseSettingsRepo});
  Future<Either<Failure, String>> call({
    String? emailAddress,
    String? phoneNumber,
    String? userName,
  }) async {
    return await baseSettingsRepo.updateInfo(
      emailAddress: emailAddress,
      phoneNumber: phoneNumber,
      userName: userName,
    );
  }
}
