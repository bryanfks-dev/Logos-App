// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sermon_note_attachment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SermonNoteAttachmentModel _$SermonNoteAttachmentModelFromJson(
  Map<String, dynamic> json,
) => _SermonNoteAttachmentModel(
  id: const UuidValueConverter().fromJson(json['id'] as String),
  noteId: const UuidValueConverter().fromJson(json['note_id'] as String),
  fileName: json['file_name'] as String,
  mimeType: json['mime_type'] as String,
  fileSize: (json['file_size'] as num).toInt(),
  storagePath: json['storage_path'] as String,
  checksumSha256: json['checksum_sha256'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  status:
      $enumDecodeNullable(_$UploadStatusEnumMap, json['status']) ??
      UploadStatus.stored,
  deletedAt: json['deleted_at'] == null
      ? null
      : DateTime.parse(json['deleted_at'] as String),
);

Map<String, dynamic> _$SermonNoteAttachmentModelToJson(
  _SermonNoteAttachmentModel instance,
) => <String, dynamic>{
  'id': const UuidValueConverter().toJson(instance.id),
  'note_id': const UuidValueConverter().toJson(instance.noteId),
  'file_name': instance.fileName,
  'mime_type': instance.mimeType,
  'file_size': instance.fileSize,
  'storage_path': instance.storagePath,
  'checksum_sha256': instance.checksumSha256,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'status': _$UploadStatusEnumMap[instance.status]!,
  'deleted_at': instance.deletedAt?.toIso8601String(),
};

const _$UploadStatusEnumMap = {
  UploadStatus.stored: 'stored',
  UploadStatus.processing: 'processing',
  UploadStatus.uploaded: 'uploaded',
};
