import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/entities/user_entity.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class GetInfoUseCase {
  final BaseSettingsRepo baseSettingsRepo;
  GetInfoUseCase({required this.baseSettingsRepo});
  Future<Either<Failure, UserEntity>> call() async {
    return await baseSettingsRepo.getInfo();
  }
}
