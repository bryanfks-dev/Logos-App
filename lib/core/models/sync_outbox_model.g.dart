// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_outbox_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncOutboxModel _$SyncOutboxModelFromJson(Map<String, dynamic> json) =>
    _SyncOutboxModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      entityType: json['entity_type'] as String,
      entityId: const UuidValueConverter().fromJson(
        json['entity_id'] as String,
      ),
      operation: json['operation'] as String,
      queuedAt: DateTime.parse(json['queued_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$SyncOutboxModelToJson(_SyncOutboxModel instance) =>
    <String, dynamic>{
      'id': const UuidValueConverter().toJson(instance.id),
      'entity_type': instance.entityType,
      'entity_id': const UuidValueConverter().toJson(instance.entityId),
      'operation': instance.operation,
      'queued_at': instance.queuedAt.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
