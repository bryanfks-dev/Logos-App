import 'package:froom/froom.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:logos/infrastructures/database/entities/gathering_entity.dart';
import 'package:logos/infrastructures/database/entities/preacher_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_series_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'sermon_notes',
  indices: [
    Index(name: 'idx_sermon_notes_gathering_id', value: ['gathering_id']),
    Index(name: 'idx_sermon_notes_series_id', value: ['series_id']),
    Index(name: 'idx_sermon_notes_preacher_id', value: ['preacher_id']),
    Index(name: 'idx_sermon_notes_deleted_at', value: ['deleted_at']),
  ],
  foreignKeys: [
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
class SermonNoteEntity {
  const new({
    required this.id,
    required this.title,
    required this.sermonDate,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    this.gatheringId,
    this.seriesId,
    this.preacherId,
    this.filePath,
    this.contentHash,
    this.plainText,
    this.syncStatus,
    this.deletedAt,
  });

  factory fromModel(SermonNoteModel model) => SermonNoteEntity(
    id: model.id.uuid,
    gatheringId: model.gatheringId?.uuid,
    seriesId: model.seriesId?.uuid,
    preacherId: model.preacherId?.uuid,
    title: model.title,
    sermonDate: model.sermonDate.toUtc().toIso8601String(),
    filePath: model.filePath,
    contentHash: model.contentHash,
    plainText: model.plainText,
    version: model.version,
    syncStatus: model.syncStatus,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
    deletedAt: model.deletedAt?.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'gathering_id')
  final String? gatheringId;

  @ColumnInfo(name: 'series_id')
  final String? seriesId;

  @ColumnInfo(name: 'preacher_id')
  final String? preacherId;

  @ColumnInfo(name: 'title')
  final String title;

  @ColumnInfo(name: 'sermon_date')
  final String sermonDate;

  @ColumnInfo(name: 'file_path')
  final String? filePath;

  @ColumnInfo(name: 'content_hash')
  final String? contentHash;

  @ColumnInfo(name: 'plain_text')
  final String? plainText;

  @ColumnInfo(name: 'version')
  final int version;

  @ColumnInfo(name: 'sync_status')
  final String? syncStatus;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  @ColumnInfo(name: 'deleted_at')
  final String? deletedAt;

  SermonNoteModel toModel() => SermonNoteModel(
    id: UuidValue.fromString(id),
    gatheringId: gatheringId == null
        ? null
        : UuidValue.fromString(gatheringId!),
    seriesId: seriesId == null ? null : UuidValue.fromString(seriesId!),
    preacherId: preacherId == null ? null : UuidValue.fromString(preacherId!),
    title: title,
    sermonDate: DateTime.parse(sermonDate),
    filePath: filePath,
    contentHash: contentHash,
    plainText: plainText,
    version: version,
    syncStatus: syncStatus,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
    deletedAt: deletedAt == null ? null : DateTime.parse(deletedAt!),
  );
}
