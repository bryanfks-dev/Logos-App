import 'package:froom/froom.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'notes_fts',
  foreignKeys: [
    ForeignKey(
      childColumns: ['note_id'],
      parentColumns: ['id'],
      entity: SermonNoteEntity,
      onDelete: .cascade,
    ),
  ],
)
class NotesFtsEntity {
  const new({
    required this.noteId,
    this.title,
    this.preacherName,
    this.plainText,
  });

  factory fromModel(NotesFtsModel model) => NotesFtsEntity(
    noteId: model.noteId.uuid,
    title: model.title,
    preacherName: model.preacherName,
    plainText: model.plainText,
  );

  @PrimaryKey()
  @ColumnInfo(name: 'note_id')
  final String noteId;

  @ColumnInfo(name: 'title')
  final String? title;

  @ColumnInfo(name: 'preacher_name')
  final String? preacherName;

  @ColumnInfo(name: 'plain_text')
  final String? plainText;

  NotesFtsModel toModel() => NotesFtsModel(
    noteId: UuidValue.fromString(noteId),
    title: title,
    preacherName: preacherName,
    plainText: plainText,
  );
}
