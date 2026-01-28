part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;
  const factory HomeState.loading() = _Loading;
  const factory HomeState.successGetNotes(List<NoteEntity> notes) =
      _SuccessGetNotes;
  const factory HomeState.successAddPinnedNote() = _SuccessAddPinnedNote;
  const factory HomeState.error(String message) = _Error;
}
