import 'dart:async';

import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/auth/domain/use_case/forget_password.dart';
import 'package:quickmind_app/src/auth/domain/use_case/login.dart';
import 'package:quickmind_app/src/auth/domain/use_case/register.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCae;
  final RegisterUseCase registerUseCae;
  final ForgetPasswordUseCase forgetPasswordUseCase;
  AuthBloc({
    required this.loginUseCae,
    required this.registerUseCae,
    required this.forgetPasswordUseCase,
  }) : super(_init()) {
    on<AuthEvent>(_onAuthEvent);
  }
  bool isSecure = true;

  FutureOr<void> _onAuthEvent(AuthEvent event, Emitter<AuthState> emit) async {
    emit(AuthState.loading());
    await event.map(
      tooglePasswordIcon: (value) {
        isSecure = !isSecure;
        emit(AuthState.successToggle(isShow: isSecure));
      },
      login: (value) async {
        final result = await loginUseCae.call(
          email: value.email,
          password: value.password,
        );
        result.fold(
          (left) => emit(AuthState.fail(reason: left.message)),
          (right) => emit(AuthState.successSignin(message: right)),
        );
      },
      register: (value) async {
        final result = await registerUseCae.call(
          email: value.emailAddress,
          password: value.password,
          fName: value.firstName,
          lName: value.lastName,
          phoneNumber: value.phoneNumber,
        );
        result.fold(
          (left) => emit(AuthState.fail(reason: left.message)),
          (right) => emit(AuthState.successCreateAccount(message: right)),
        );
      },
      forgetPassword: (value) async {
        final result = await forgetPasswordUseCase.call(
          emailAddress: value.emailAddress,
        );
        result.fold(
          (left) => emit(AuthState.fail(reason: left.message)),
          (right) => emit(AuthState.successForgetPassword(message: right)),
        );
      },
    );
  }
}
