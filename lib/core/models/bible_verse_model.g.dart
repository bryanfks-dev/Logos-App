// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bible_verse_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BibleVerseModel _$BibleVerseModelFromJson(Map<String, dynamic> json) =>
    _BibleVerseModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      translation: json['translation'] as String,
      bookId: (json['book_id'] as num).toInt(),
      bookName: json['book_name'] as String,
      chapter: (json['chapter'] as num).toInt(),
      verse: (json['verse'] as num).toInt(),
      text: json['text'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$BibleVerseModelToJson(_BibleVerseModel instance) =>
    <String, dynamic>{
      'id': const UuidValueConverter().toJson(instance.id),
      'translation': instance.translation,
      'book_id': instance.bookId,
      'book_name': instance.bookName,
      'chapter': instance.chapter,
      'verse': instance.verse,
      'text': instance.text,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
