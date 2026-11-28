import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/bible_fts_entity.dart';
import 'package:logos/infrastructures/database/entities/bible_verse_entity.dart';

@dao
abstract class BibleRepository {
  @Query(
    'SELECT * FROM bible_verses '
    'WHERE translation = :translation AND book_id = :bookId '
    'AND chapter = :chapter ORDER BY verse ASC',
  )
  Future<List<BibleVerseEntity>> findChapter(
    String translation,
    int bookId,
    int chapter,
  );

  @Insert(onConflict: .replace)
  Future<void> upsertVerse(BibleVerseEntity entity);

  @Insert(onConflict: .replace)
  Future<void> upsertFts(BibleFtsEntity entity);

  @Query('SELECT * FROM bible_fts WHERE verse_id = :verseId')
  Future<BibleFtsEntity?> findFtsByVerseId(String verseId);
}
