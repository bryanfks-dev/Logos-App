// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notes_fts_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotesFtsModel _$NotesFtsModelFromJson(Map<String, dynamic> json) =>
    _NotesFtsModel(
      noteId: const UuidValueConverter().fromJson(json['note_id'] as String),
      title: json['title'] as String?,
      preacherName: json['preacher_name'] as String?,
      plainText: json['plain_text'] as String?,
    );

Map<String, dynamic> _$NotesFtsModelToJson(_NotesFtsModel instance) =>
    <String, dynamic>{
      'note_id': const UuidValueConverter().toJson(instance.noteId),
      'title': instance.title,
      'preacher_name': instance.preacherName,
      'plain_text': instance.plainText,
    };
