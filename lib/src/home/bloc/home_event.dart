part of 'home_bloc.dart';

@freezed
abstract class HomeEvent with _$HomeEvent {
  const factory HomeEvent.started() = _Started;
  const factory HomeEvent.getAllNotes() = _GetNotes;
  const factory HomeEvent.addPinnedNote() = _AddPinnedNote;
}