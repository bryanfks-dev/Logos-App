import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/preacher_entity.dart';

@dao
abstract class PreacherRepository {
  @Query('SELECT * FROM preachers WHERE deleted_at IS NULL ORDER BY name ASC')
  Future<List<PreacherEntity>> findAllActive();

  @Query('SELECT * FROM preachers WHERE id = :id')
  Future<PreacherEntity?> findById(String id);

  @Insert(onConflict: .replace)
  Future<void> upsert(PreacherEntity entity);

  @Insert(onConflict: .replace)
  Future<void> upsertAll(List<PreacherEntity> entities);
}
