import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/entities/user_entity.dart';

abstract class BaseSettingsRepo {
  Future<Either<Failure, UserEntity>> getInfo();
  Future<Either<Failure, String>> updateInfo({
    String? emailAddress,
    String? phoneNumber,
    String? userName,
  });
  Future<Either<Failure, bool>> activateNotifications();
  Future<Either<Failure, String>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  });
  Future<Either<Failure, String>> logOut();
  Future<Either<Failure, String>> deleteAccount();
}
