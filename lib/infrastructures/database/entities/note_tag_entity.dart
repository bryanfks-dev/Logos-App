import 'package:froom/froom.dart';
import 'package:logos/core/models/note_tag_model.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';
import 'package:logos/infrastructures/database/entities/tag_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'note_tags',
  primaryKeys: ['note_id', 'tag_id'],
  indices: [
    Index(name: 'idx_note_tags_tag_id', value: ['tag_id']),
  ],
  foreignKeys: [
    ForeignKey(
      childColumns: ['note_id'],
      parentColumns: ['id'],
      entity: SermonNoteEntity,
      onDelete: .cascade,
    ),
    ForeignKey(
      childColumns: ['tag_id'],
      parentColumns: ['id'],
      entity: TagEntity,
      onDelete: .cascade,
    ),
  ],
)
class NoteTagEntity {
  const new({
    required this.noteId,
    required this.tagId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory fromModel(NoteTagModel model) => NoteTagEntity(
    noteId: model.noteId.uuid,
    tagId: model.tagId.uuid,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
  );

  @ColumnInfo(name: 'note_id')
  final String noteId;

  @ColumnInfo(name: 'tag_id')
  final String tagId;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  NoteTagModel toModel() => NoteTagModel(
    noteId: UuidValue.fromString(noteId),
    tagId: UuidValue.fromString(tagId),
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
  );
}
