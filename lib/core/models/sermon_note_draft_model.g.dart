// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sermon_note_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SermonNoteDraftModel _$SermonNoteDraftModelFromJson(
  Map<String, dynamic> json,
) => _SermonNoteDraftModel(
  id: const UuidValueConverter().fromJson(json['id'] as String),
  lastSavedAt: DateTime.parse(json['last_saved_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  noteId: const NullableUuidValueConverter().fromJson(
    json['note_id'] as String?,
  ),
  gatheringId: const NullableUuidValueConverter().fromJson(
    json['gathering_id'] as String?,
  ),
  seriesId: const NullableUuidValueConverter().fromJson(
    json['series_id'] as String?,
  ),
  preacherId: const NullableUuidValueConverter().fromJson(
    json['preacher_id'] as String?,
  ),
  title: json['title'] as String? ?? '',
  sermonDate: json['sermon_date'] == null
      ? null
      : DateTime.parse(json['sermon_date'] as String),
  contentJson: json['content_json'] as String? ?? '',
  plainText: json['plain_text'] as String? ?? '',
  tags: json['tags'] == null
      ? const []
      : const StringListJsonConverter().fromJson(json['tags'] as String),
  verses: json['verses'] == null
      ? const []
      : const NoteVerseListJsonConverter().fromJson(json['verses'] as String),
);

Map<String, dynamic> _$SermonNoteDraftModelToJson(
  _SermonNoteDraftModel instance,
) => <String, dynamic>{
  'id': const UuidValueConverter().toJson(instance.id),
  'last_saved_at': instance.lastSavedAt.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'note_id': const NullableUuidValueConverter().toJson(instance.noteId),
  'gathering_id': const NullableUuidValueConverter().toJson(
    instance.gatheringId,
  ),
  'series_id': const NullableUuidValueConverter().toJson(instance.seriesId),
  'preacher_id': const NullableUuidValueConverter().toJson(instance.preacherId),
  'title': instance.title,
  'sermon_date': instance.sermonDate?.toIso8601String(),
  'content_json': instance.contentJson,
  'plain_text': instance.plainText,
  'tags': const StringListJsonConverter().toJson(instance.tags),
  'verses': const NoteVerseListJsonConverter().toJson(instance.verses),
};
