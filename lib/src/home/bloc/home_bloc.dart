import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(_Initial()) {
    on<HomeEvent>(_onHomeEvents);
  }

  FutureOr<void> _onHomeEvents(HomeEvent event, Emitter<HomeState> emit) async {
    await event.map<Future<void>>(
      started: (e) async {
        emit(const HomeState.loading());
      },
      getAllNotes: (e) async {
        emit(const HomeState.loading());
      },
      addPinnedNote: (e) async {
        emit(const HomeState.loading());
      },
    );
  }
}
