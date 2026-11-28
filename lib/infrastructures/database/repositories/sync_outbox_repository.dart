import 'package:froom/froom.dart';
import 'package:logos/infrastructures/database/entities/sync_outbox_entity.dart';

@dao
abstract class SyncOutboxRepository {
  @Query('SELECT * FROM sync_outboxes ORDER BY queued_at ASC')
  Future<List<SyncOutboxEntity>> findPending();

  @Insert(onConflict: .replace)
  Future<void> enqueue(SyncOutboxEntity entity);

  @Query('DELETE FROM sync_outboxes WHERE id = :id')
  Future<void> deleteById(String id);
}
