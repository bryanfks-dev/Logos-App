// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_bible_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OfflineBibleModel _$OfflineBibleModelFromJson(Map<String, dynamic> json) =>
    _OfflineBibleModel(
      code: json['code'] as String,
      name: json['name'] as String,
      sizeLabel: json['size_label'] as String,
      isDownloaded: json['is_downloaded'] as bool? ?? true,
    );

Map<String, dynamic> _$OfflineBibleModelToJson(_OfflineBibleModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'size_label': instance.sizeLabel,
      'is_downloaded': instance.isDownloaded,
    };
