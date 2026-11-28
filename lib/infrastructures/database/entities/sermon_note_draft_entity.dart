import 'package:froom/froom.dart';
import 'package:logos/core/converters/json_list_converter.dart';
import 'package:logos/core/models/sermon_note_draft_model.dart';
import 'package:logos/infrastructures/database/entities/gathering_entity.dart';
import 'package:logos/infrastructures/database/entities/preacher_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_series_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'sermon_note_drafts',
  indices: [
    Index(name: 'idx_sermon_note_drafts_note_id', value: ['note_id']),
    Index(
      name: 'idx_sermon_note_drafts_last_saved_at',
      value: ['last_saved_at'],
    ),
  ],
  foreignKeys: [
    ForeignKey(
      childColumns: ['note_id'],
      parentColumns: ['id'],
      entity: SermonNoteEntity,
      onDelete: .cascade,
    ),
    ForeignKey(
      childColumns: ['gathering_id'],
      parentColumns: ['id'],
      entity: GatheringEntity,
      onDelete: .setNull,
    ),
    ForeignKey(
      childColumns: ['series_id'],
      parentColumns: ['id'],
      entity: SermonSeriesEntity,
      onDelete: .setNull,
    ),
    ForeignKey(
      childColumns: ['preacher_id'],
      parentColumns: ['id'],
      entity: PreacherEntity,
      onDelete: .setNull,
    ),
  ],
)
class SermonNoteDraftEntity {
  const new({
    required this.id,
    required this.title,
    required this.contentJson,
    required this.plainText,
    required this.tags,
    required this.verses,
    required this.lastSavedAt,
    required this.createdAt,
    required this.updatedAt,
    this.noteId,
    this.gatheringId,
    this.seriesId,
    this.preacherId,
    this.sermonDate,
  });

  factory fromModel(SermonNoteDraftModel model) => SermonNoteDraftEntity(
    id: model.id.uuid,
    noteId: model.noteId?.uuid,
    gatheringId: model.gatheringId?.uuid,
    seriesId: model.seriesId?.uuid,
    preacherId: model.preacherId?.uuid,
    title: model.title,
    sermonDate: model.sermonDate?.toUtc().toIso8601String(),
    contentJson: model.contentJson,
    plainText: model.plainText,
    tags: _kTagsConverter.toJson(model.tags),
    verses: _kVersesConverter.toJson(model.verses),
    lastSavedAt: model.lastSavedAt.toUtc().toIso8601String(),
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
  );

  static const StringListJsonConverter _kTagsConverter = .new();
  static const NoteVerseListJsonConverter _kVersesConverter = .new();

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'note_id')
  final String? noteId;

  @ColumnInfo(name: 'gathering_id')
  final String? gatheringId;

  @ColumnInfo(name: 'series_id')
  final String? seriesId;

  @ColumnInfo(name: 'preacher_id')
  final String? preacherId;

  @ColumnInfo(name: 'title')
  final String title;

  @ColumnInfo(name: 'sermon_date')
  final String? sermonDate;

  @ColumnInfo(name: 'content_json')
  final String contentJson;

  @ColumnInfo(name: 'plain_text')
  final String plainText;

  @ColumnInfo(name: 'tags')
  final String tags;

  @ColumnInfo(name: 'verses')
  final String verses;

  @ColumnInfo(name: 'last_saved_at')
  final String lastSavedAt;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  SermonNoteDraftModel toModel() => SermonNoteDraftModel(
    id: UuidValue.fromString(id),
    noteId: noteId == null ? null : UuidValue.fromString(noteId!),
    gatheringId: gatheringId == null
        ? null
        : UuidValue.fromString(gatheringId!),
    seriesId: seriesId == null ? null : UuidValue.fromString(seriesId!),
    preacherId: preacherId == null ? null : UuidValue.fromString(preacherId!),
    title: title,
    sermonDate: sermonDate == null ? null : DateTime.parse(sermonDate!),
    contentJson: contentJson,
    plainText: plainText,
    tags: _kTagsConverter.fromJson(tags),
    verses: _kVersesConverter.fromJson(verses),
    lastSavedAt: DateTime.parse(lastSavedAt),
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
  );
}
