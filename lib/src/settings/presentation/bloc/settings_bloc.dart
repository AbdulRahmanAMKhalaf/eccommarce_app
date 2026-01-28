import 'dart:async';

import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/entities/user_entity.dart';
import 'package:quickmind_app/src/settings/domain/use_case/activate_notifications.dart';
import 'package:quickmind_app/src/settings/domain/use_case/change_password.dart';
import 'package:quickmind_app/src/settings/domain/use_case/delete_account.dart';
import 'package:quickmind_app/src/settings/domain/use_case/get_info.dart';
import 'package:quickmind_app/src/settings/domain/use_case/sign_out.dart';
import 'package:quickmind_app/src/settings/domain/use_case/update_info.dart';

part 'settings_event.dart';
part 'settings_state.dart';
part 'settings_bloc.freezed.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final UpdateInfoUseCase updateInfoUseCase;
  final ActivateNotificationsUseCase activateNotificationsUseCase;
  final ChangePasswordUseCase changePasswordUseCase;
  final DeleteAccountUseCase deleteAccountUseCase;
  final GetInfoUseCase getInfoUseCase;
  final SignOutUseCase signOutUseCase;
  SettingsBloc({
    required this.activateNotificationsUseCase,
    required this.changePasswordUseCase,
    required this.deleteAccountUseCase,
    required this.getInfoUseCase,
    required this.signOutUseCase,
    required this.updateInfoUseCase,
  }) : super(_init()) {
    on<SettingsEvent>(_onSettingsEvents);
  }

  FutureOr<void> _onSettingsEvents(
    SettingsEvent event,
    Emitter<SettingsState> emit,
  ) async {
    await event.map(
      getInfo: (value) async {
        final response = await getInfoUseCase.call();
        response.fold(
          (l) => emit(SettingsState.fail(message: l.message)),
          (r) => emit(SettingsState.successGetInfo(user: r)),
        );
      },
      editinfo: (value) async {
        final response = await updateInfoUseCase.call(
          emailAddress: value.newEmailAddress,
          phoneNumber: value.newPhoneNumber,
          userName: value.newUserName,
        );
        response.fold(
          (l) => emit(SettingsState.fail(message: l.message)),
          (r) => emit(SettingsState.successUpdateInfo(message: r)),
        );
      },
      accessNotifications: (value) async {
        final response = await activateNotificationsUseCase.call();
        response.fold(
          (l) => emit(SettingsState.fail(message: l.message)),
          (r) => emit(SettingsState.successtogglePFcm(isActivate: r)),
        );
      },
      changePassword: (value) async {
        final response = await changePasswordUseCase.call(
          newPassword: value.newPassword,
          oldPassword: value.currentPassword,
          confirmNewPassword: value.confirmNewPassword,
        );
        response.fold(
          (l) => emit(SettingsState.fail(message: l.message)),
          (r) => emit(SettingsState.successChnagePassword(message: r)),
        );
      },
      signout: (value) async {
        final response = await signOutUseCase.call();
        response.fold(
          (l) => emit(SettingsState.fail(message: l.message)),
          (r) => emit(SettingsState.successSignout(message: r)),
        );
      },
      deleteAccount: (value) async {
        final response = await deleteAccountUseCase.call();
        response.fold(
          (l) => emit(SettingsState.fail(message: l.message)),
          (r) => emit(SettingsState.successDeleteAccount(message: r)),
        );
      },
    );
  }
}
