import 'package:froom/froom.dart';
import 'package:logos/core/models/sermon_series_model.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'sermon_series',
  indices: [
    Index(name: 'idx_sermon_series_deleted_at', value: ['deleted_at']),
  ],
)
class SermonSeriesEntity {
  const new({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    this.description,
    this.deletedAt,
  });

  factory fromModel(SermonSeriesModel model) => SermonSeriesEntity(
    id: model.id.uuid,
    name: model.name,
    description: model.description,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
    deletedAt: model.deletedAt?.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'name')
  final String name;

  @ColumnInfo(name: 'description')
  final String? description;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  @ColumnInfo(name: 'deleted_at')
  final String? deletedAt;

  SermonSeriesModel toModel() => SermonSeriesModel(
    id: UuidValue.fromString(id),
    name: name,
    description: description,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
    deletedAt: deletedAt == null ? null : DateTime.parse(deletedAt!),
  );
}
