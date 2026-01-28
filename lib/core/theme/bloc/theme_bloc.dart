import 'dart:async';

import 'package:quickmind_app/core/index.dart';

part 'theme_event.dart';
part 'theme_state.dart';
part 'theme_bloc.freezed.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(_Initial()) {
    on<ThemeEvent>(_changeThemeEvent);
  }

  FutureOr<void> _changeThemeEvent(
    ThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    emit(ThemeState.loading());
    await event.map(
      changeTheme: (value) {
        if (locator<CacheHelper>().getBoolData('isDark') == true) {
          locator<CacheHelper>().setData('isDark', false);
        } else {
          locator<CacheHelper>().setData('isDark', true);
        }
        emit(ThemeState.success(message: 'Change Theme Successfully'));
      },
    );
  }
}
