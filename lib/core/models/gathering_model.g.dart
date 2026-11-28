// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gathering_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GatheringModel _$GatheringModelFromJson(Map<String, dynamic> json) =>
    _GatheringModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      name: json['name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      colorHex: json['color_hex'] as String?,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$GatheringModelToJson(_GatheringModel instance) =>
    <String, dynamic>{
      'id': const UuidValueConverter().toJson(instance.id),
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'color_hex': instance.colorHex,
      'sort_order': instance.sortOrder,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };
