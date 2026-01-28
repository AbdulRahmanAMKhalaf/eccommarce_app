// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteModel _$NoteModelFromJson(Map<String, dynamic> json) => _NoteModel(
  title: json['title'] as String,
  body: json['body'] as String,
  category: json['category'] as String,
  description: json['description'] as String,
  createdAt: json['createdAt'] as String?,
  id: json['id'] as String?,
  updatedAt: json['updatedAt'] as String?,
);

Map<String, dynamic> _$NoteModelToJson(_NoteModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'category': instance.category,
      'description': instance.description,
      'createdAt': instance.createdAt,
      'id': instance.id,
      'updatedAt': instance.updatedAt,
    };
