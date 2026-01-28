import 'dart:async';

import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';

import 'package:quickmind_app/src/create_note/domain/usecase/create_note.dart';
import 'package:quickmind_app/src/create_note/domain/usecase/update_note.dart';
import 'package:quickmind_app/src/create_note/domain/usecase/find_note.dart';

part 'note_event.dart';
part 'note_state.dart';
part 'note_bloc.freezed.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final CreateNoteUseCase createNoteUseCase;
  final UpdateNoteUseCase updateNoteUseCase;
  final FindNoteUseCase findNoteUseCase;

  NoteBloc({
    required this.createNoteUseCase,
    required this.updateNoteUseCase,
    required this.findNoteUseCase,
  }) : super(const NoteState.initial()) {
    on<NoteEvent>(_onNoteEvents);
  }
  String categoryType = 'Personal';
  FutureOr<void> _onNoteEvents(NoteEvent event, Emitter<NoteState> emit) async {
    await event.map(
      createNote: (value) async {
        emit(const NoteState.loading());
        final result = await createNoteUseCase.call(value.note);
        result.fold(
          (l) => emit(NoteState.error(l.message)),
          (r) => emit(const NoteState.successCreate()),
        );
      },
      updateNote: (value) async {
        emit(const NoteState.loading());
        final result = await updateNoteUseCase.call(value.note);
        result.fold(
          (l) => emit(NoteState.error(l.message)),
          (r) => emit(const NoteState.successUpdate()),
        );
      },
      noteFind: (value) async {
        emit(const NoteState.loading());
        final result = await findNoteUseCase.call(value.id);
        result.fold(
          (l) => emit(NoteState.error(l.message)),
          (r) => emit(NoteState.successFind(r)),
        );
      },
      selectCategoryType: (value) {
        categoryType = value.category;
        emit(NoteState.successGetCategoryType(categoryType));
      },
    );
  }
}
