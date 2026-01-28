import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quickmind_app/src/create_note/domain/entity/note.dart';

part 'note_model.freezed.dart';
part 'note_model.g.dart';

@freezed
abstract class NoteModel with _$NoteModel {
  const factory NoteModel({
    required String title,
    required String body,
    required String category,
    required String description,
    String? createdAt,
    String? id,
    String? updatedAt,
  }) = _NoteModel;

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  factory NoteModel.fromEntity(NoteEntity entity) => NoteModel(
    title: entity.title,
    body: entity.body,
    category: entity.category,
    description: entity.description,
    createdAt: entity.createdAt,
    id: entity.id,
    updatedAt: entity.updatedAt,
  );
}

extension NoteModelMapper on NoteModel {
  NoteEntity toEntity() => NoteEntity(
    title: title,
    body: body,
    category: category,
    description: description,
    createdAt: createdAt,
    id: id,
    updatedAt: updatedAt,
  );
}
