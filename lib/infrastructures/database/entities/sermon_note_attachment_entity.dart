import 'package:froom/froom.dart';
import 'package:logos/core/enums/upload_status.dart';
import 'package:logos/core/models/sermon_note_attachment_model.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'note_attachments',
  indices: [
    Index(name: 'idx_note_attachments_note_id', value: ['note_id']),
    Index(name: 'idx_note_attachments_updated_at', value: ['updated_at']),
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
class SermonNoteAttachmentEntity {
  const new({
    required this.id,
    required this.noteId,
    required this.fileName,
    required this.mimeType,
    required this.fileSize,
    required this.storagePath,
    required this.checksumSha256,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  factory fromModel(SermonNoteAttachmentModel model) =>
      SermonNoteAttachmentEntity(
        id: model.id.uuid,
        noteId: model.noteId.uuid,
        fileName: model.fileName,
        mimeType: model.mimeType,
        fileSize: model.fileSize,
        storagePath: model.storagePath,
        checksumSha256: model.checksumSha256,
        status: model.status.value,
        createdAt: model.createdAt.toUtc().toIso8601String(),
        updatedAt: model.updatedAt.toUtc().toIso8601String(),
        deletedAt: model.deletedAt?.toUtc().toIso8601String(),
      );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'note_id')
  final String noteId;

  @ColumnInfo(name: 'file_name')
  final String fileName;

  @ColumnInfo(name: 'mime_type')
  final String mimeType;

  @ColumnInfo(name: 'file_size')
  final int fileSize;

  @ColumnInfo(name: 'storage_path')
  final String storagePath;

  @ColumnInfo(name: 'checksum_sha256')
  final String checksumSha256;

  @ColumnInfo(name: 'status')
  final String status;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  @ColumnInfo(name: 'deleted_at')
  final String? deletedAt;

  SermonNoteAttachmentModel toModel() => SermonNoteAttachmentModel(
    id: UuidValue.fromString(id),
    noteId: UuidValue.fromString(noteId),
    fileName: fileName,
    mimeType: mimeType,
    fileSize: fileSize,
    storagePath: storagePath,
    checksumSha256: checksumSha256,
    status: UploadStatus.fromValue(status),
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
    deletedAt: deletedAt == null ? null : DateTime.parse(deletedAt!),
  );
}
