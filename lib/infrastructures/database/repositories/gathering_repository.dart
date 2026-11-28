import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/gathering_entity.dart';

@dao
abstract class GatheringRepository {
  @Query(
    'SELECT * FROM gatherings WHERE deleted_at IS NULL ORDER BY sort_order ASC',
  )
  Future<List<GatheringEntity>> findAllActive();

  @Query('SELECT * FROM gatherings WHERE id = :id')
  Future<GatheringEntity?> findById(String id);

  @Insert(onConflict: .replace)
  Future<void> upsert(GatheringEntity entity);

  @Insert(onConflict: .replace)
  Future<void> upsertAll(List<GatheringEntity> entities);

  @Query('DELETE FROM gatherings WHERE id = :id')
  Future<void> deleteById(String id);
}
