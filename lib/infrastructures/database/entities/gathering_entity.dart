import 'package:froom/froom.dart';
import 'package:logos/core/models/gathering_model.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'gatherings',
  indices: [
    Index(name: 'idx_gatherings_deleted_at', value: ['deleted_at']),
  ],
)
class GatheringEntity {
  const new({
    required this.id,
    required this.name,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
    this.colorHex,
    this.deletedAt,
  });

  factory fromModel(GatheringModel model) => GatheringEntity(
    id: model.id.uuid,
    name: model.name,
    colorHex: model.colorHex,
    sortOrder: model.sortOrder,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
    deletedAt: model.deletedAt?.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'name')
  final String name;

  @ColumnInfo(name: 'color_hex')
  final String? colorHex;

  @ColumnInfo(name: 'sort_order')
  final int sortOrder;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  @ColumnInfo(name: 'deleted_at')
  final String? deletedAt;

  GatheringModel toModel() => GatheringModel(
    id: UuidValue.fromString(id),
    name: name,
    colorHex: colorHex,
    sortOrder: sortOrder,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
    deletedAt: deletedAt == null ? null : DateTime.parse(deletedAt!),
  );
}
