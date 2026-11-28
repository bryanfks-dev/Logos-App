// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sermon_series_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SermonSeriesModel _$SermonSeriesModelFromJson(Map<String, dynamic> json) =>
    _SermonSeriesModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      name: json['name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      description: json['description'] as String?,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$SermonSeriesModelToJson(_SermonSeriesModel instance) =>
    <String, dynamic>{
      'id': const UuidValueConverter().toJson(instance.id),
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'description': instance.description,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };
