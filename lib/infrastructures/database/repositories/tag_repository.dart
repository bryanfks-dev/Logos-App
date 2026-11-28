import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/note_tag_entity.dart';
import 'package:logos/infrastructures/database/entities/tag_entity.dart';

@dao
abstract class TagRepository {
  @Query('SELECT * FROM tags ORDER BY name ASC')
  Future<List<TagEntity>> findAll();

  @Query('SELECT * FROM tags WHERE id = :id')
  Future<TagEntity?> findById(String id);

  @Insert(onConflict: .replace)
  Future<void> upsertTag(TagEntity entity);

  @Insert(onConflict: .replace)
  Future<void> upsertNoteTag(NoteTagEntity entity);

  @Query('SELECT * FROM note_tags WHERE note_id = :noteId')
  Future<List<NoteTagEntity>> findNoteTagsByNoteId(String noteId);
}
