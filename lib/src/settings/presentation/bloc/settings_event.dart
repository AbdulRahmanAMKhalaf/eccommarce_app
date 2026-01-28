part of 'settings_bloc.dart';

@freezed
class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.getInfo() = _getInfo;
  const factory SettingsEvent.editinfo({
    required String newEmailAddress,
    required String newUserName,
    required String newPhoneNumber,
  }) = _editInfo;
  const factory SettingsEvent.accessNotifications() = _accessNotifications;
  const factory SettingsEvent.changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) = _changePassword;
  const factory SettingsEvent.signout() = _signout;
  const factory SettingsEvent.deleteAccount() = _deleteAccount;
}
