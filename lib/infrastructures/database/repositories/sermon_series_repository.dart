import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/sermon_series_entity.dart';

@dao
abstract class SermonSeriesRepository {
  @Query(
    'SELECT * FROM sermon_series WHERE deleted_at IS NULL ORDER BY name ASC',
  )
  Future<List<SermonSeriesEntity>> findAllActive();

  @Query('SELECT * FROM sermon_series WHERE id = :id')
  Future<SermonSeriesEntity?> findById(String id);

  @Insert(onConflict: .replace)
  Future<void> upsert(SermonSeriesEntity entity);

  @Insert(onConflict: .replace)
  Future<void> upsertAll(List<SermonSeriesEntity> entities);
}
