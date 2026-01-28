part of 'note_bloc.dart';

@freezed
abstract class NoteEvent with _$NoteEvent {
  const factory NoteEvent.createNote(NoteEntity note) = _CreateNote;
  const factory NoteEvent.updateNote(NoteEntity note) = _UpdateNote;
  const factory NoteEvent.noteFind(String id) = _NoteFind;
  const factory NoteEvent.selectCategoryType(String category) = _CategoryType;
}
