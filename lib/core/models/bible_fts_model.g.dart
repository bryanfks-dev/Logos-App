// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_fts_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleFtsModel _$BibleFtsModelFromJson(Map<String, dynamic> json) =>
    _BibleFtsModel(
      verseId: const UuidValueConverter().fromJson(json['verse_id'] as String),
      translation: json['translation'] as String,
      displayRef: json['display_ref'] as String,
      text: json['text'] as String,
    );

Map<String, dynamic> _$BibleFtsModelToJson(_BibleFtsModel instance) =>
    <String, dynamic>{
      'verse_id': const UuidValueConverter().toJson(instance.verseId),
      'translation': instance.translation,
      'display_ref': instance.displayRef,
      'text': instance.text,
    };
