import 'package:froom/froom.dart';
import 'package:logos/core/models/tag_model.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'tags',
  indices: [
    Index(name: 'idx_tags_name', unique: true, value: ['name']),
  ],
)
class TagEntity {
  const new({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  factory fromModel(TagModel model) => TagEntity(
    id: model.id.uuid,
    name: model.name,
    createdAt: model.createdAt.toUtc().toIso8601String(),
    updatedAt: model.updatedAt.toUtc().toIso8601String(),
  );

  @PrimaryKey()
  @ColumnInfo(name: 'id')
  final String id;

  @ColumnInfo(name: 'name')
  final String name;

  @ColumnInfo(name: 'created_at')
  final String createdAt;

  @ColumnInfo(name: 'updated_at')
  final String updatedAt;

  TagModel toModel() => TagModel(
    id: UuidValue.fromString(id),
    name: name,
    createdAt: DateTime.parse(createdAt),
    updatedAt: DateTime.parse(updatedAt),
  );
}
