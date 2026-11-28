// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preacher_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PreacherModel _$PreacherModelFromJson(Map<String, dynamic> json) =>
    _PreacherModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      name: json['name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      churchName: json['church_name'] as String?,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$PreacherModelToJson(_PreacherModel instance) =>
    <String, dynamic>{
      'id': const UuidValueConverter().toJson(instance.id),
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'church_name': instance.churchName,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };
