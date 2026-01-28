part of 'note_bloc.dart';

@freezed
abstract class NoteState with _$NoteState {
  const factory NoteState.initial() = _Initial;
  const factory NoteState.loading() = _Loading;
  const factory NoteState.successCreate() = _SuccessCreate;
  const factory NoteState.successUpdate() = _SuccessUpdate;
  const factory NoteState.error(String message) = _Error;
  const factory NoteState.successFind(bool status, {String? id}) = _SuccessFind;
  const factory NoteState.successGetCategoryType(String category) = _SuccessGetCategoryType;
}
