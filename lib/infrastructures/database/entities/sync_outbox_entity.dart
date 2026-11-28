import 'package:froom/froom.dart';
import 'package:logos/core/models/sync_outbox_model.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'sync_outboxes',
  indices: [
    Index(name: 'idx_sync_outbox_queue', value: ['entity_type', 'queued_at']),
  ],
)
class SyncOutboxEntity {
  const new({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.queuedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory fromModel(SyncOutboxModel model) => SyncOutboxEntity(
    id: model.id.uuid,
    entityType: model.entityType,
    entityId: model.entityId.uuid,
    operation: model.operation,
    queuedAt: model.queuedAt.toUtc().toIso8601String(),
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'entity_type')
  final String entityType;

  @ColumnInfo(name: 'entity_id')
  final String entityId;

  @ColumnInfo(name: 'operation')
  final String operation;

  @ColumnInfo(name: 'queued_at')
  final String queuedAt;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  SyncOutboxModel toModel() => SyncOutboxModel(
    id: UuidValue.fromString(id),
    entityType: entityType,
    entityId: UuidValue.fromString(entityId),
    operation: operation,
    queuedAt: DateTime.parse(queuedAt),
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
  );
}
