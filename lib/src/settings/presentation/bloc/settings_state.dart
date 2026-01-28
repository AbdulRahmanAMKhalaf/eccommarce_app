part of 'settings_bloc.dart';

@freezed
class SettingsState with _$SettingsState {
  const factory SettingsState.init() = _init;
  const factory SettingsState.loading() = _loading;

  const factory SettingsState.fail({required String message}) = _fail;
  const factory SettingsState.successGetInfo({required UserEntity user}) =
      _successGetInfo;
  const factory SettingsState.successSignout({String? message}) =
      _successSignout;
  const factory SettingsState.successDeleteAccount({String? message}) =
      _successDeleteAccount;
  const factory SettingsState.successtogglePFcm({String? message,required bool isActivate}) =
      _successtogglePFcm;
  const factory SettingsState.successChnagePassword({String? message}) =
      _successChnagePassword;
  const factory SettingsState.successUpdateInfo({String? message}) =
      _successUpdateInfo;
}
