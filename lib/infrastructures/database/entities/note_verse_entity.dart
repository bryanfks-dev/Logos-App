import 'package:froom/froom.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'note_verses',
  indices: [
    Index(name: 'idx_note_verses_note_id', value: ['note_id']),
  ],
  foreignKeys: [
    ForeignKey(
      childColumns: ['note_id'],
      parentColumns: ['id'],
      entity: SermonNoteEntity,
      onDelete: .cascade,
    ),
  ],
)
class NoteVerseEntity {
  const new({
    required this.id,
    required this.noteId,
    required this.translation,
    required this.bookId,
    required this.chapter,
    required this.verseStart,
    required this.displayRef,
    required this.createdAt,
    required this.updatedAt,
    this.verseEnd,
  });

  factory fromModel(NoteVerseModel model) => NoteVerseEntity(
    id: model.id.uuid,
    noteId: model.noteId.uuid,
    translation: model.translation,
    bookId: model.bookId,
    chapter: model.chapter,
    verseStart: model.verseStart,
    verseEnd: model.verseEnd,
    displayRef: model.displayRef,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'note_id')
  final String noteId;

  @ColumnInfo(name: 'translation')
  final String translation;

  @ColumnInfo(name: 'book_id')
  final int bookId;

  @ColumnInfo(name: 'chapter')
  final int chapter;

  @ColumnInfo(name: 'verse_start')
  final int verseStart;

  @ColumnInfo(name: 'verse_end')
  final int? verseEnd;

  @ColumnInfo(name: 'display_ref')
  final String displayRef;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  NoteVerseModel toModel() => NoteVerseModel(
    id: UuidValue.fromString(id),
    noteId: UuidValue.fromString(noteId),
    translation: translation,
    bookId: bookId,
    chapter: chapter,
    verseStart: verseStart,
    verseEnd: verseEnd,
    displayRef: displayRef,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
  );
}
