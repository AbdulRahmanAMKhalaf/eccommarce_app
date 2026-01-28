part of 'auth_bloc.dart';

@freezed
abstract class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login({
    required String email,
    required String password,
  }) = _login;
  const factory AuthEvent.register({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String emailAddress,
    required String password,
  }) = _register;
  const factory AuthEvent.forgetPassword({required String emailAddress}) =
      _forgetpassword;
  const factory AuthEvent.tooglePasswordIcon() = _togglePasswordIcon;
}
