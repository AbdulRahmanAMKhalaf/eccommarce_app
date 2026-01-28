import 'package:freezed_annotation/freezed_annotation.dart';

part 'note.freezed.dart';

@freezed
abstract class NoteEntity with _$NoteEntity {
  const factory NoteEntity({
    required String title,
    required String body,
    required String category,
    required String description,
    String? createdAt,
    String? id,
    String? updatedAt,
  }) = _NoteEntity;
}
