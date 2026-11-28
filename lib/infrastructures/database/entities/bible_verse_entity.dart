import 'package:froom/froom.dart';
import 'package:logos/core/models/bible_verse_model.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'bible_verses',
  indices: [
    Index(
      name: 'idx_bible_verses_ref',
      value: ['translation', 'book_id', 'chapter', 'verse'],
    ),
  ],
)
class BibleVerseEntity {
  const new({
    required this.id,
    required this.translation,
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    required this.text,
    required this.createdAt,
    required this.updatedAt,
  });

  factory fromModel(BibleVerseModel model) => BibleVerseEntity(
    id: model.id.uuid,
    translation: model.translation,
    bookId: model.bookId,
    bookName: model.bookName,
    chapter: model.chapter,
    verse: model.verse,
    text: model.text,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'translation')
  final String translation;

  @ColumnInfo(name: 'book_id')
  final int bookId;

  @ColumnInfo(name: 'book_name')
  final String bookName;

  @ColumnInfo(name: 'chapter')
  final int chapter;

  @ColumnInfo(name: 'verse')
  final int verse;

  @ColumnInfo(name: 'text')
  final String text;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  BibleVerseModel toModel() => BibleVerseModel(
    id: UuidValue.fromString(id),
    translation: translation,
    bookId: bookId,
    bookName: bookName,
    chapter: chapter,
    verse: verse,
    text: text,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
  );
}
