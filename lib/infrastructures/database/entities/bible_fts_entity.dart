import 'package:froom/froom.dart';
import 'package:logos/core/models/bible_fts_model.dart';
import 'package:logos/infrastructures/database/entities/bible_verse_entity.dart';
import 'package:uuid/uuid.dart';

@Entity(
  tableName: 'bible_fts',
  foreignKeys: [
    ForeignKey(
      childColumns: ['verse_id'],
      parentColumns: ['id'],
      entity: BibleVerseEntity,
      onDelete: .cascade,
    ),
  ],
)
class BibleFtsEntity {
  const new({
    required this.verseId,
    required this.translation,
    required this.displayRef,
    required this.text,
  });

  factory fromModel(BibleFtsModel model) => BibleFtsEntity(
    verseId: model.verseId.uuid,
    translation: model.translation,
    displayRef: model.displayRef,
    text: model.text,
  );

  @PrimaryKey()
  @ColumnInfo(name: 'verse_id')
  final String verseId;

  @ColumnInfo(name: 'translation')
  final String translation;

  @ColumnInfo(name: 'display_ref')
  final String displayRef;

  @ColumnInfo(name: 'text')
  final String text;

  BibleFtsModel toModel() => BibleFtsModel(
    verseId: UuidValue.fromString(verseId),
    translation: translation,
    displayRef: displayRef,
    text: text,
  );
}
