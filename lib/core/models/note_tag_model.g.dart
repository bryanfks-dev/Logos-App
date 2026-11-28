// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_tag_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteTagModel _$NoteTagModelFromJson(Map<String, dynamic> json) =>
    _NoteTagModel(
      noteId: const UuidValueConverter().fromJson(json['note_id'] as String),
      tagId: const UuidValueConverter().fromJson(json['tag_id'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$NoteTagModelToJson(_NoteTagModel instance) =>
    <String, dynamic>{
      'note_id': const UuidValueConverter().toJson(instance.noteId),
      'tag_id': const UuidValueConverter().toJson(instance.tagId),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
