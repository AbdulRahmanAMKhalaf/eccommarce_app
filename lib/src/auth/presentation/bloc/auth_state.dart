part of 'auth_bloc.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.init()=_init;
  const factory AuthState.loading() = _loading;
  const factory AuthState.successSignin({required String message}) = _successSignin;
    const factory AuthState.successCreateAccount({required String message}) = _successCreateAccount;
  const factory AuthState.successForgetPassword({required String message}) = _successForgetPassword;
  const factory AuthState.successToggle({required bool isShow}) = _successToggle;

  const factory AuthState.fail({required String reason}) = _fail;
}
