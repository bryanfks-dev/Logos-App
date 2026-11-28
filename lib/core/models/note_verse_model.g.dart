// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_verse_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteVerseModel _$NoteVerseModelFromJson(Map<String, dynamic> json) =>
    _NoteVerseModel(
      id: const UuidValueConverter().fromJson(json['id'] as String),
      noteId: const UuidValueConverter().fromJson(json['note_id'] as String),
      translation: json['translation'] as String,
      bookId: (json['book_id'] as num).toInt(),
      chapter: (json['chapter'] as num).toInt(),
      verseStart: (json['verse_start'] as num).toInt(),
      displayRef: json['display_ref'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      verseEnd: (json['verse_end'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NoteVerseModelToJson(_NoteVerseModel instance) =>
    <String, dynamic>{
      'id': const UuidValueConverter().toJson(instance.id),
      'note_id': const UuidValueConverter().toJson(instance.noteId),
      'translation': instance.translation,
      'book_id': instance.bookId,
      'chapter': instance.chapter,
      'verse_start': instance.verseStart,
      'display_ref': instance.displayRef,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'verse_end': instance.verseEnd,
    };
