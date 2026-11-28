// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sermon_note_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SermonNoteModel _$SermonNoteModelFromJson(Map<String, dynamic> json) =>
    _SermonNoteModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      title: json['title'] as String,
      sermonDate: DateTime.parse(json['sermon_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      gatheringId: const NullableUuidValueConverter().fromJson(
        json['gathering_id'] as String?,
      ),
      seriesId: const NullableUuidValueConverter().fromJson(
        json['series_id'] as String?,
      ),
      preacherId: const NullableUuidValueConverter().fromJson(
        json['preacher_id'] as String?,
      ),
      filePath: json['file_path'] as String?,
      contentHash: json['content_hash'] as String?,
      plainText: json['plain_text'] as String?,
      version: (json['version'] as num?)?.toInt() ?? 1,
      syncStatus: json['sync_status'] as String?,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$SermonNoteModelToJson(
  _SermonNoteModel instance,
) => <String, dynamic>{
  'id': const UuidValueConverter().toJson(instance.id),
  'title': instance.title,
  'sermon_date': instance.sermonDate.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'gathering_id': const NullableUuidValueConverter().toJson(
    instance.gatheringId,
  ),
  'series_id': const NullableUuidValueConverter().toJson(instance.seriesId),
  'preacher_id': const NullableUuidValueConverter().toJson(instance.preacherId),
  'file_path': instance.filePath,
  'content_hash': instance.contentHash,
  'plain_text': instance.plainText,
  'version': instance.version,
  'sync_status': instance.syncStatus,
  'deleted_at': instance.deletedAt?.toIso8601String(),
};
