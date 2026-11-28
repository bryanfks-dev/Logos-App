import 'package:froom/froom.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'preachers',
  indices: [
    Index(name: 'idx_preachers_deleted_at', value: ['deleted_at']),
  ],
)
class PreacherEntity {
  const new({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    this.churchName,
    this.deletedAt,
  });

  factory fromModel(PreacherModel model) => PreacherEntity(
    id: model.id.uuid,
    name: model.name,
    churchName: model.churchName,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
    deletedAt: model.deletedAt?.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'name')
  final String name;

  @ColumnInfo(name: 'church_name')
  final String? churchName;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  @ColumnInfo(name: 'deleted_at')
  final String? deletedAt;

  PreacherModel toModel() => PreacherModel(
    id: UuidValue.fromString(id),
    name: name,
    churchName: churchName,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
    deletedAt: deletedAt == null ? null : DateTime.parse(deletedAt!),
  );
}
