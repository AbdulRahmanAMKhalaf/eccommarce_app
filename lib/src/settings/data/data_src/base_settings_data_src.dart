import 'package:quickmind_app/src/settings/data/model/user/user_model.dart';

abstract class BaseSettingsDataSrc {
  Future<UserModel> getInfo();
  Future<String> editInfo({
    String? emailAddress,
    String? userName,
    String? phoneNumber,
  });
  Future<String> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  });
  Future<bool> activateNotifications();
  Future<String> logOut();
  Future<String> deleteAccount();
}
