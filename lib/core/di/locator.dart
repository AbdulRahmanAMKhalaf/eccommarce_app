import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quickmind_app/src/auth/data/data_src/base_data_src.dart';
import 'package:quickmind_app/src/auth/data/data_src/remote_data_src.dart';
import 'package:quickmind_app/src/auth/data/repo/data_auth_repo.dart';
import 'package:quickmind_app/src/auth/domain/repo/base_auth_repo.dart';
import 'package:quickmind_app/src/auth/domain/use_case/forget_password.dart';
import 'package:quickmind_app/src/auth/domain/use_case/login.dart';
import 'package:quickmind_app/src/auth/domain/use_case/register.dart';
import 'package:quickmind_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:quickmind_app/src/create_note/domain/usecase/find_note.dart';
import 'package:quickmind_app/src/create_note/presentation/bloc/note_bloc.dart';
import 'package:quickmind_app/src/settings/data/data_src/base_settings_data_src.dart';
import 'package:quickmind_app/src/settings/data/data_src/settings_data_src.dart';
import 'package:quickmind_app/src/settings/data/repo/settings_data_repo.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';
import 'package:quickmind_app/src/settings/domain/use_case/activate_notifications.dart';
import 'package:quickmind_app/src/settings/domain/use_case/change_password.dart';
import 'package:quickmind_app/src/settings/domain/use_case/delete_account.dart';
import 'package:quickmind_app/src/settings/domain/use_case/get_info.dart';
import 'package:quickmind_app/src/settings/domain/use_case/sign_out.dart';
import 'package:quickmind_app/src/settings/domain/use_case/update_info.dart';
import 'package:quickmind_app/src/settings/presentation/bloc/settings_bloc.dart';
import 'package:flutter/material.dart';
import 'package:quickmind_app/core/firebase/firebase_services.dart';
import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/core/theme/bloc/theme_bloc.dart';
import 'package:quickmind_app/src/create_note/data/data_src/base_note_data_src.dart';
import 'package:quickmind_app/src/create_note/data/data_src/note_data_src.dart';
import 'package:quickmind_app/src/create_note/data/repo/note_repo.dart';
import 'package:quickmind_app/src/create_note/domain/repo/base_repo.dart';
import 'package:quickmind_app/src/create_note/domain/usecase/create_note.dart';
import 'package:quickmind_app/src/create_note/domain/usecase/update_note.dart';

final locator = GetIt.instance;

Future<void> locatorSetup() async {
  locator.registerSingleton<GlobalKey<NavigatorState>>(
    GlobalKey<NavigatorState>(),
  );

  locator.registerSingletonAsync<SharedPreferences>(
    () async => SharedPreferences.getInstance(),
  );

  locator.registerSingletonAsync<CacheHelper>(
    () async =>
        CacheHelper(preferences: await locator.getAsync<SharedPreferences>()),
    dependsOn: [SharedPreferences],
  );

  locator.registerLazySingleton(() => FlutterSecureStorage());
  locator.registerLazySingleton<SecureStorage>(
    () => SecureStorage(storage: locator<FlutterSecureStorage>()),
  );

  locator.registerLazySingleton<Dio>(
    () => CustomDio(customSecureStorage: locator<SecureStorage>()).createDio(),
  );
  locator.registerLazySingleton<ApiServices>(() => ApiServices(locator<Dio>()));

  locator.registerLazySingleton<FlutterLocalNotificationsPlugin>(
    () => FlutterLocalNotificationsPlugin(),
  );
  locator.registerLazySingleton<NotificationService>(
    () => NotificationService(
      messaging: locator<FirebaseMessaging>(),
      localPlugin: locator<FlutterLocalNotificationsPlugin>(),
    ),
  );

  locator.registerLazySingleton(() => ThemeBloc());

  ///----------------->>>> Auth <<<<---------------///
  locator.registerLazySingleton<BaseAuthRepo>(
    () => DataAuthRepo(locator<BaseAuthDataSrc>()),
  );
  locator.registerLazySingleton<BaseAuthDataSrc>(() => RemoteAuthDataSrc());

  locator.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(locator<BaseAuthRepo>()),
  );
  locator.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(locator<BaseAuthRepo>()),
  );
  locator.registerLazySingleton(
    () => ForgetPasswordUseCase(locator<BaseAuthRepo>()),
  );

  locator.registerFactory(
    () => AuthBloc(
      loginUseCae: locator<LoginUseCase>(),
      registerUseCae: locator<RegisterUseCase>(),
      forgetPasswordUseCase: locator<ForgetPasswordUseCase>(),
    ),
  );

  ///----------------->>>> Settings <<<<---------------///

  locator.registerLazySingleton<BaseSettingsDataSrc>(() => SettingsDataSrc());
  locator.registerLazySingleton<BaseSettingsRepo>(
    () => SettingsDataRepo(locator<BaseSettingsDataSrc>()),
  );
  locator.registerLazySingleton<GetInfoUseCase>(
    () => GetInfoUseCase(baseSettingsRepo: locator<BaseSettingsRepo>()),
  );
  locator.registerLazySingleton<UpdateInfoUseCase>(
    () => UpdateInfoUseCase(baseSettingsRepo: locator<BaseSettingsRepo>()),
  );
  locator.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(baseSettingsRepo: locator<BaseSettingsRepo>()),
  );
  locator.registerLazySingleton<DeleteAccountUseCase>(
    () => DeleteAccountUseCase(baseSettingsRepo: locator<BaseSettingsRepo>()),
  );
  locator.registerLazySingleton<ActivateNotificationsUseCase>(
    () => ActivateNotificationsUseCase(
      baseSettingsRepo: locator<BaseSettingsRepo>(),
    ),
  );
  locator.registerLazySingleton<ChangePasswordUseCase>(
    () => ChangePasswordUseCase(baseSettingsRepo: locator<BaseSettingsRepo>()),
  );
  locator.registerFactory<SettingsBloc>(
    () => SettingsBloc(
      activateNotificationsUseCase: locator<ActivateNotificationsUseCase>(),
      changePasswordUseCase: locator<ChangePasswordUseCase>(),
      deleteAccountUseCase: locator<DeleteAccountUseCase>(),
      getInfoUseCase: locator<GetInfoUseCase>(),
      signOutUseCase: locator<SignOutUseCase>(),
      updateInfoUseCase: locator<UpdateInfoUseCase>(),
    ),
  );

  ///----------------->>>> Create Note <<<<---------------///
  locator.registerLazySingleton<BaseNoteDataSrc>(() => NoteDataSrc());
  locator.registerLazySingleton<NoteBaseRepo>(
    () => NoteRepo(locator<BaseNoteDataSrc>()),
  );
  locator.registerLazySingleton<CreateNoteUseCase>(
    () => CreateNoteUseCase(noteBaseRepo: locator<NoteBaseRepo>()),
  );
  locator.registerLazySingleton<UpdateNoteUseCase>(
    () => UpdateNoteUseCase(noteBaseRepo: locator<NoteBaseRepo>()),
  );
  locator.registerLazySingleton<FindNoteUseCase>(
    () => FindNoteUseCase(noteBaseRepo: locator<NoteBaseRepo>()),
  );

  locator.registerFactory<NoteBloc>(
    () => NoteBloc(
      createNoteUseCase: locator<CreateNoteUseCase>(),
      updateNoteUseCase: locator<UpdateNoteUseCase>(),
      findNoteUseCase: locator<FindNoteUseCase>(),
    ),
  );

  ///----------------->>>> Firebase <<<<---------------///

  locator.registerLazySingleton<FirebaseServices>(
    () => FirebaseServices(
      firebaseAuth: locator<FirebaseAuth>(),
      firebaseFirestore: locator<FirebaseFirestore>(),
      secureStorage: locator<SecureStorage>(),
      crashlytics: locator<FirebaseCrashlytics>(),
      analytics: locator<FirebaseAnalytics>(),
    ),
  );

  locator.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  locator.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );
  locator.registerLazySingleton<FirebaseMessaging>(
    () => FirebaseMessaging.instance,
  );
  locator.registerLazySingleton<FirebaseCrashlytics>(
    () => FirebaseCrashlytics.instance,
  );
  locator.registerLazySingleton<FirebaseAnalytics>(
    () => FirebaseAnalytics.instance,
  );
}

Future<void> preAppSetup() async {
  final cacheHelper = locator<CacheHelper>();

  if (!cacheHelper.isContainKey('isDark')) {
    await cacheHelper.setData('isDark', false);
  }

  if (!cacheHelper.isContainKey('isEnabled')) {
    await cacheHelper.setData('isEnabled', false);
  }
  if (!cacheHelper.isContainKey('isSplash')) {
    await cacheHelper.setData('isSplash', false);
  }
  if (!cacheHelper.isContainKey('isLoggedIn')) {
    await cacheHelper.setData('isLoggedIn', false);
  }
}
