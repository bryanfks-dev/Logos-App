// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteSummaryModel _$NoteSummaryModelFromJson(Map<String, dynamic> json) =>
    _NoteSummaryModel(
      id: json['id'] as String,
      title: json['title'] as String,
      dateLabel: json['date_label'] as String,
      speaker: json['speaker'] as String,
      excerpt: json['excerpt'] as String,
      scriptureReferences: (json['scripture_references'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      series: json['series'] as String?,
      category: json['category'] as String?,
      book: json['book'] as String?,
      isRecent: json['is_recent'] as bool? ?? false,
    );

Map<String, dynamic> _$NoteSummaryModelToJson(_NoteSummaryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'date_label': instance.dateLabel,
      'speaker': instance.speaker,
      'excerpt': instance.excerpt,
      'scripture_references': instance.scriptureReferences,
      'series': instance.series,
      'category': instance.category,
      'book': instance.book,
      'is_recent': instance.isRecent,
    };
