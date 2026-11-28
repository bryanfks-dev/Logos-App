import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/note_verse_entity.dart';
import 'package:logos/infrastructures/database/entities/notes_fts_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_attachment_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';

@dao
abstract class SermonNoteRepository {
  @Query(
    'SELECT * FROM sermon_notes '
    'WHERE deleted_at IS NULL ORDER BY sermon_date DESC',
  )
  Future<List<SermonNoteEntity>> findAllActive();

  @Query('SELECT * FROM sermon_notes WHERE id = :id')
  Future<SermonNoteEntity?> findById(String id);

  @Insert(onConflict: .replace)
  Future<void> upsertNote(SermonNoteEntity entity);

  @Insert(onConflict: .replace)
  Future<void> upsertNotes(List<SermonNoteEntity> entities);

  @Insert(onConflict: .replace)
  Future<void> upsertNoteVerse(NoteVerseEntity entity);

  @Query('SELECT * FROM note_verses WHERE note_id = :noteId')
  Future<List<NoteVerseEntity>> findVersesByNoteId(String noteId);

  @Insert(onConflict: .replace)
  Future<void> upsertNotesFts(NotesFtsEntity entity);

  @Query('SELECT * FROM notes_fts WHERE note_id = :noteId')
  Future<NotesFtsEntity?> findFtsByNoteId(String noteId);

  @Query(
    'SELECT * FROM notes_fts '
    "WHERE LOWER(COALESCE(title, '')) LIKE :pattern "
    "OR LOWER(COALESCE(preacher_name, '')) LIKE :pattern "
    "OR LOWER(COALESCE(plain_text, '')) LIKE :pattern",
  )
  Future<List<NotesFtsEntity>> searchFts(String pattern);

  @Insert(onConflict: .replace)
  Future<void> upsertAttachment(SermonNoteAttachmentEntity entity);

  @Query(
    'SELECT * FROM note_attachments '
    'WHERE note_id = :noteId AND deleted_at IS NULL',
  )
  Future<List<SermonNoteAttachmentEntity>> findAttachmentsByNoteId(
    String noteId,
  );
}
