import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_draft_entity.dart';

@dao
abstract class SermonNoteDraftRepository {
  @Query('SELECT * FROM sermon_note_drafts ORDER BY last_saved_at DESC')
  Future<List<SermonNoteDraftEntity>> findAll();

  @Query('SELECT * FROM sermon_note_drafts WHERE id = :id')
  Future<SermonNoteDraftEntity?> findById(String id);

  @Query('SELECT * FROM sermon_note_drafts WHERE note_id = :noteId')
  Future<SermonNoteDraftEntity?> findByNoteId(String noteId);

  @Insert(onConflict: .replace)
  Future<void> upsert(SermonNoteDraftEntity entity);

  @Query('DELETE FROM sermon_note_drafts WHERE id = :id')
  Future<void> deleteById(String id);

  @Query('DELETE FROM sermon_note_drafts WHERE note_id = :noteId')
  Future<void> deleteByNoteId(String noteId);
}
