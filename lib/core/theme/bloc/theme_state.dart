part of 'theme_bloc.dart';

@freezed
class ThemeState with _$ThemeState {
  const factory ThemeState.initial() = _Initial;
  const factory ThemeState.loading() = _loading;
  const factory ThemeState.success({required String message}) = _success;
  const factory ThemeState.fail({required String message}) = _fail;
}
