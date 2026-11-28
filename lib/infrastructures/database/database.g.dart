// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// **************************************************************************
// FroomGenerator
// **************************************************************************

// ignore_for_file: type=lint
abstract class $DatabaseBuilderContract {
  /// Adds migrations to the builder.
  $DatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $DatabaseBuilderContract addCallback(Callback callback);

  /// Recreates the database instead of crashing when there is no migration
  /// from its version to the current one, deleting all of its data.
  $DatabaseBuilderContract fallbackToDestructiveMigration();

  /// Opens the database with the [databaseFactory] instead of the default
  /// one of the platform, e.g. to use another SQLite library.
  $DatabaseBuilderContract databaseFactory(
    sqflite.DatabaseFactory databaseFactory,
  );

  /// Encrypts the database with the [password], which requires an encrypted
  /// build of SQLite like SQLite3MultipleCiphers or SQLCipher.
  ///
  /// In-memory databases are not stored and thus not encrypted.
  $DatabaseBuilderContract password(String password);

  /// Creates the database and initializes it.
  Future<Database> build();
}

// ignore: avoid_classes_with_only_static_members
class $FroomDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $DatabaseBuilderContract databaseBuilder(String name) =>
      _$DatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $DatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$DatabaseBuilder(null);
}

class _$DatabaseBuilder implements $DatabaseBuilderContract {
  _$DatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  bool _fallbackToDestructiveMigration = false;

  sqflite.DatabaseFactory? _databaseFactory;

  String? _password;

  @override
  $DatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $DatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  $DatabaseBuilderContract fallbackToDestructiveMigration() {
    _fallbackToDestructiveMigration = true;
    return this;
  }

  @override
  $DatabaseBuilderContract databaseFactory(
    sqflite.DatabaseFactory databaseFactory,
  ) {
    _databaseFactory = databaseFactory;
    return this;
  }

  @override
  $DatabaseBuilderContract password(String password) {
    EncryptionAdapter.validatePassword(password);
    _password = password;
    return this;
  }

  @override
  Future<Database> build() async {
    final databaseFactory = _databaseFactory ?? sqfliteDatabaseFactory;
    final path = name != null
        ? await databaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$Database();
    database.database = await database.open(
      databaseFactory,
      path,
      // in-memory databases are not stored
      name != null ? _password : null,
      _migrations,
      _callback,
      _fallbackToDestructiveMigration,
    );
    return database;
  }
}

class _$Database extends Database {
  _$Database([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  GatheringRepository? _gatheringRepositoryInstance;

  SermonSeriesRepository? _sermonSeriesRepositoryInstance;

  PreacherRepository? _preacherRepositoryInstance;

  TagRepository? _tagRepositoryInstance;

  SermonNoteRepository? _sermonNoteRepositoryInstance;

  BibleRepository? _bibleRepositoryInstance;

  SyncOutboxRepository? _syncOutboxRepositoryInstance;

  SermonNoteDraftRepository? _sermonNoteDraftRepositoryInstance;

  Future<sqflite.Database> open(
    sqflite.DatabaseFactory databaseFactory,
    String path,
    String? password,
    List<Migration> migrations, [
    Callback? callback,
    bool fallbackToDestructiveMigration = false,
  ]) async {
    Future<void> createSchema(sqflite.Database database) async {
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `gatherings` (`id` TEXT NOT NULL, `name` TEXT NOT NULL, `color_hex` TEXT, `sort_order` INTEGER NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, `deleted_at` TEXT, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `sermon_series` (`id` TEXT NOT NULL, `name` TEXT NOT NULL, `description` TEXT, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, `deleted_at` TEXT, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `preachers` (`id` TEXT NOT NULL, `name` TEXT NOT NULL, `church_name` TEXT, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, `deleted_at` TEXT, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `tags` (`id` TEXT NOT NULL, `name` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `sermon_notes` (`id` TEXT NOT NULL, `gathering_id` TEXT, `series_id` TEXT, `preacher_id` TEXT, `title` TEXT NOT NULL, `sermon_date` TEXT NOT NULL, `file_path` TEXT, `content_hash` TEXT, `plain_text` TEXT, `version` INTEGER NOT NULL, `sync_status` TEXT, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, `deleted_at` TEXT, FOREIGN KEY (`gathering_id`) REFERENCES `gatherings` (`id`) ON UPDATE NO ACTION ON DELETE SET NULL, FOREIGN KEY (`series_id`) REFERENCES `sermon_series` (`id`) ON UPDATE NO ACTION ON DELETE SET NULL, FOREIGN KEY (`preacher_id`) REFERENCES `preachers` (`id`) ON UPDATE NO ACTION ON DELETE SET NULL, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `note_tags` (`note_id` TEXT NOT NULL, `tag_id` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, FOREIGN KEY (`note_id`) REFERENCES `sermon_notes` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, PRIMARY KEY (`note_id`, `tag_id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `note_verses` (`id` TEXT NOT NULL, `note_id` TEXT NOT NULL, `translation` TEXT NOT NULL, `book_id` INTEGER NOT NULL, `chapter` INTEGER NOT NULL, `verse_start` INTEGER NOT NULL, `verse_end` INTEGER, `display_ref` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, FOREIGN KEY (`note_id`) REFERENCES `sermon_notes` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `notes_fts` (`note_id` TEXT NOT NULL, `title` TEXT, `preacher_name` TEXT, `plain_text` TEXT, FOREIGN KEY (`note_id`) REFERENCES `sermon_notes` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, PRIMARY KEY (`note_id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `bible_verses` (`id` TEXT NOT NULL, `translation` TEXT NOT NULL, `book_id` INTEGER NOT NULL, `book_name` TEXT NOT NULL, `chapter` INTEGER NOT NULL, `verse` INTEGER NOT NULL, `text` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `bible_fts` (`verse_id` TEXT NOT NULL, `translation` TEXT NOT NULL, `display_ref` TEXT NOT NULL, `text` TEXT NOT NULL, FOREIGN KEY (`verse_id`) REFERENCES `bible_verses` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, PRIMARY KEY (`verse_id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `sync_outboxes` (`id` TEXT NOT NULL, `entity_type` TEXT NOT NULL, `entity_id` TEXT NOT NULL, `operation` TEXT NOT NULL, `queued_at` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `note_attachments` (`id` TEXT NOT NULL, `note_id` TEXT NOT NULL, `file_name` TEXT NOT NULL, `mime_type` TEXT NOT NULL, `file_size` INTEGER NOT NULL, `storage_path` TEXT NOT NULL, `checksum_sha256` TEXT NOT NULL, `status` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, `deleted_at` TEXT, FOREIGN KEY (`note_id`) REFERENCES `sermon_notes` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE TABLE IF NOT EXISTS `sermon_note_drafts` (`id` TEXT NOT NULL, `note_id` TEXT, `gathering_id` TEXT, `series_id` TEXT, `preacher_id` TEXT, `title` TEXT NOT NULL, `sermon_date` TEXT, `content_json` TEXT NOT NULL, `plain_text` TEXT NOT NULL, `tags` TEXT NOT NULL, `verses` TEXT NOT NULL, `last_saved_at` TEXT NOT NULL, `created_at` TEXT NOT NULL, `updated_at` TEXT NOT NULL, FOREIGN KEY (`note_id`) REFERENCES `sermon_notes` (`id`) ON UPDATE NO ACTION ON DELETE CASCADE, FOREIGN KEY (`gathering_id`) REFERENCES `gatherings` (`id`) ON UPDATE NO ACTION ON DELETE SET NULL, FOREIGN KEY (`series_id`) REFERENCES `sermon_series` (`id`) ON UPDATE NO ACTION ON DELETE SET NULL, FOREIGN KEY (`preacher_id`) REFERENCES `preachers` (`id`) ON UPDATE NO ACTION ON DELETE SET NULL, PRIMARY KEY (`id`))',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_gatherings_deleted_at` ON `gatherings` (`deleted_at`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_series_deleted_at` ON `sermon_series` (`deleted_at`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_preachers_deleted_at` ON `preachers` (`deleted_at`)',
      );
      await database.execute(
        'CREATE UNIQUE INDEX IF NOT EXISTS `idx_tags_name` ON `tags` (`name`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_notes_gathering_id` ON `sermon_notes` (`gathering_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_notes_series_id` ON `sermon_notes` (`series_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_notes_preacher_id` ON `sermon_notes` (`preacher_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_notes_deleted_at` ON `sermon_notes` (`deleted_at`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_note_tags_tag_id` ON `note_tags` (`tag_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_note_verses_note_id` ON `note_verses` (`note_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_bible_verses_ref` ON `bible_verses` (`translation`, `book_id`, `chapter`, `verse`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sync_outbox_queue` ON `sync_outboxes` (`entity_type`, `queued_at`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_note_attachments_note_id` ON `note_attachments` (`note_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_note_attachments_updated_at` ON `note_attachments` (`updated_at`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_note_drafts_note_id` ON `sermon_note_drafts` (`note_id`)',
      );
      await database.execute(
        'CREATE INDEX IF NOT EXISTS `idx_sermon_note_drafts_last_saved_at` ON `sermon_note_drafts` (`last_saved_at`)',
      );
    }

    Future<void> recreateSchema(sqflite.Database database) async {
      await MigrationAdapter.dropAllTables(database);
      await createSchema(database);
      await callback?.onDestructiveMigration?.call(database);
    }

    // foreign keys are enabled after migrations, which can't disable
    // them within their transaction
    var enableForeignKeysOnOpen = false;

    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        // before any other statement accesses the database
        await EncryptionAdapter.setPassword(database, password);
        if (await MigrationAdapter.isUpgradePending(database, 1)) {
          enableForeignKeysOnOpen = true;
        } else {
          await database.execute('PRAGMA foreign_keys = ON');
        }
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        if (enableForeignKeysOnOpen) {
          await database.execute('PRAGMA foreign_keys = ON');
        }
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        if (fallbackToDestructiveMigration &&
            !MigrationAdapter.hasMigrationPath(
              startVersion,
              endVersion,
              migrations,
            )) {
          await recreateSchema(database);
          return;
        }

        final foreignKeyViolations =
            await MigrationAdapter.getForeignKeyViolations(database);
        await MigrationAdapter.runMigrations(
          database,
          startVersion,
          endVersion,
          migrations,
        );

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
        await MigrationAdapter.checkForeignKeys(database, foreignKeyViolations);
      },
      onDowngrade: fallbackToDestructiveMigration
          ? (database, startVersion, endVersion) => recreateSchema(database)
          : null,
      onCreate: (database, version) async {
        await createSchema(database);

        await callback?.onCreate?.call(database, version);
      },
    );
    final database = await explainMissingSqliteModules(
      () => databaseFactory.openDatabase(path, options: databaseOptions),
    );
    return EncryptionAdapter.checkPassword(database, password);
  }

  @override
  List<String> get entityTableNames => const [
    'gatherings',
    'sermon_series',
    'preachers',
    'tags',
    'sermon_notes',
    'note_tags',
    'note_verses',
    'notes_fts',
    'bible_verses',
    'bible_fts',
    'sync_outboxes',
    'note_attachments',
    'sermon_note_drafts',
  ];

  @override
  GatheringRepository get gatheringRepository {
    return _gatheringRepositoryInstance ??= _$GatheringRepository(
      database,
      changeListener,
    );
  }

  @override
  SermonSeriesRepository get sermonSeriesRepository {
    return _sermonSeriesRepositoryInstance ??= _$SermonSeriesRepository(
      database,
      changeListener,
    );
  }

  @override
  PreacherRepository get preacherRepository {
    return _preacherRepositoryInstance ??= _$PreacherRepository(
      database,
      changeListener,
    );
  }

  @override
  TagRepository get tagRepository {
    return _tagRepositoryInstance ??= _$TagRepository(database, changeListener);
  }

  @override
  SermonNoteRepository get sermonNoteRepository {
    return _sermonNoteRepositoryInstance ??= _$SermonNoteRepository(
      database,
      changeListener,
    );
  }

  @override
  BibleRepository get bibleRepository {
    return _bibleRepositoryInstance ??= _$BibleRepository(
      database,
      changeListener,
    );
  }

  @override
  SyncOutboxRepository get syncOutboxRepository {
    return _syncOutboxRepositoryInstance ??= _$SyncOutboxRepository(
      database,
      changeListener,
    );
  }

  @override
  SermonNoteDraftRepository get sermonNoteDraftRepository {
    return _sermonNoteDraftRepositoryInstance ??= _$SermonNoteDraftRepository(
      database,
      changeListener,
    );
  }
}

class _$GatheringRepository extends GatheringRepository {
  _$GatheringRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _gatheringEntityInsertionAdapter = InsertionAdapter(
        database,
        'gatherings',
        (GatheringEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'color_hex': item.colorHex,
          'sort_order': item.sortOrder,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
          'deleted_at': item.deletedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<GatheringEntity> _gatheringEntityInsertionAdapter;

  @override
  Future<List<GatheringEntity>> findAllActive() async {
    return _queryAdapter.queryList(
      'SELECT * FROM gatherings WHERE deleted_at IS NULL ORDER BY sort_order ASC',
      mapper: (Map<String, Object?> row) => GatheringEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        sortOrder: row['sort_order'] as int,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        colorHex: row['color_hex'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
    );
  }

  @override
  Future<GatheringEntity?> findById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM gatherings WHERE id = ?1',
      mapper: (Map<String, Object?> row) => GatheringEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        sortOrder: row['sort_order'] as int,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        colorHex: row['color_hex'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
      arguments: [id],
    );
  }

  @override
  Future<void> deleteById(String id) async {
    await _queryAdapter.queryNoReturn(
      'DELETE FROM gatherings WHERE id = ?1',
      arguments: [id],
    );
  }

  @override
  Future<void> upsert(GatheringEntity entity) async {
    await _gatheringEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertAll(List<GatheringEntity> entities) async {
    await _gatheringEntityInsertionAdapter.insertList(
      entities,
      OnConflictStrategy.replace,
    );
  }
}

class _$SermonSeriesRepository extends SermonSeriesRepository {
  _$SermonSeriesRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _sermonSeriesEntityInsertionAdapter = InsertionAdapter(
        database,
        'sermon_series',
        (SermonSeriesEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'description': item.description,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
          'deleted_at': item.deletedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SermonSeriesEntity>
  _sermonSeriesEntityInsertionAdapter;

  @override
  Future<List<SermonSeriesEntity>> findAllActive() async {
    return _queryAdapter.queryList(
      'SELECT * FROM sermon_series WHERE deleted_at IS NULL ORDER BY name ASC',
      mapper: (Map<String, Object?> row) => SermonSeriesEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        description: row['description'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
    );
  }

  @override
  Future<SermonSeriesEntity?> findById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM sermon_series WHERE id = ?1',
      mapper: (Map<String, Object?> row) => SermonSeriesEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        description: row['description'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
      arguments: [id],
    );
  }

  @override
  Future<void> upsert(SermonSeriesEntity entity) async {
    await _sermonSeriesEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertAll(List<SermonSeriesEntity> entities) async {
    await _sermonSeriesEntityInsertionAdapter.insertList(
      entities,
      OnConflictStrategy.replace,
    );
  }
}

class _$PreacherRepository extends PreacherRepository {
  _$PreacherRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _preacherEntityInsertionAdapter = InsertionAdapter(
        database,
        'preachers',
        (PreacherEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'church_name': item.churchName,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
          'deleted_at': item.deletedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<PreacherEntity> _preacherEntityInsertionAdapter;

  @override
  Future<List<PreacherEntity>> findAllActive() async {
    return _queryAdapter.queryList(
      'SELECT * FROM preachers WHERE deleted_at IS NULL ORDER BY name ASC',
      mapper: (Map<String, Object?> row) => PreacherEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        churchName: row['church_name'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
    );
  }

  @override
  Future<PreacherEntity?> findById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM preachers WHERE id = ?1',
      mapper: (Map<String, Object?> row) => PreacherEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        churchName: row['church_name'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
      arguments: [id],
    );
  }

  @override
  Future<void> upsert(PreacherEntity entity) async {
    await _preacherEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertAll(List<PreacherEntity> entities) async {
    await _preacherEntityInsertionAdapter.insertList(
      entities,
      OnConflictStrategy.replace,
    );
  }
}

class _$TagRepository extends TagRepository {
  _$TagRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _tagEntityInsertionAdapter = InsertionAdapter(
        database,
        'tags',
        (TagEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
        },
      ),
      _noteTagEntityInsertionAdapter = InsertionAdapter(
        database,
        'note_tags',
        (NoteTagEntity item) => <String, Object?>{
          'note_id': item.noteId,
          'tag_id': item.tagId,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<TagEntity> _tagEntityInsertionAdapter;

  final InsertionAdapter<NoteTagEntity> _noteTagEntityInsertionAdapter;

  @override
  Future<List<TagEntity>> findAll() async {
    return _queryAdapter.queryList(
      'SELECT * FROM tags ORDER BY name ASC',
      mapper: (Map<String, Object?> row) => TagEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
      ),
    );
  }

  @override
  Future<TagEntity?> findById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM tags WHERE id = ?1',
      mapper: (Map<String, Object?> row) => TagEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
      ),
      arguments: [id],
    );
  }

  @override
  Future<List<NoteTagEntity>> findNoteTagsByNoteId(String noteId) async {
    return _queryAdapter.queryList(
      'SELECT * FROM note_tags WHERE note_id = ?1',
      mapper: (Map<String, Object?> row) => NoteTagEntity(
        noteId: row['note_id'] as String,
        tagId: row['tag_id'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
      ),
      arguments: [noteId],
    );
  }

  @override
  Future<void> upsertTag(TagEntity entity) async {
    await _tagEntityInsertionAdapter.insert(entity, OnConflictStrategy.replace);
  }

  @override
  Future<void> upsertNoteTag(NoteTagEntity entity) async {
    await _noteTagEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }
}

class _$SermonNoteRepository extends SermonNoteRepository {
  _$SermonNoteRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _sermonNoteEntityInsertionAdapter = InsertionAdapter(
        database,
        'sermon_notes',
        (SermonNoteEntity item) => <String, Object?>{
          'id': item.id,
          'gathering_id': item.gatheringId,
          'series_id': item.seriesId,
          'preacher_id': item.preacherId,
          'title': item.title,
          'sermon_date': item.sermonDate,
          'file_path': item.filePath,
          'content_hash': item.contentHash,
          'plain_text': item.plainText,
          'version': item.version,
          'sync_status': item.syncStatus,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
          'deleted_at': item.deletedAt,
        },
      ),
      _noteVerseEntityInsertionAdapter = InsertionAdapter(
        database,
        'note_verses',
        (NoteVerseEntity item) => <String, Object?>{
          'id': item.id,
          'note_id': item.noteId,
          'translation': item.translation,
          'book_id': item.bookId,
          'chapter': item.chapter,
          'verse_start': item.verseStart,
          'verse_end': item.verseEnd,
          'display_ref': item.displayRef,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
        },
      ),
      _notesFtsEntityInsertionAdapter = InsertionAdapter(
        database,
        'notes_fts',
        (NotesFtsEntity item) => <String, Object?>{
          'note_id': item.noteId,
          'title': item.title,
          'preacher_name': item.preacherName,
          'plain_text': item.plainText,
        },
      ),
      _sermonNoteAttachmentEntityInsertionAdapter = InsertionAdapter(
        database,
        'note_attachments',
        (SermonNoteAttachmentEntity item) => <String, Object?>{
          'id': item.id,
          'note_id': item.noteId,
          'file_name': item.fileName,
          'mime_type': item.mimeType,
          'file_size': item.fileSize,
          'storage_path': item.storagePath,
          'checksum_sha256': item.checksumSha256,
          'status': item.status,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
          'deleted_at': item.deletedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SermonNoteEntity> _sermonNoteEntityInsertionAdapter;

  final InsertionAdapter<NoteVerseEntity> _noteVerseEntityInsertionAdapter;

  final InsertionAdapter<NotesFtsEntity> _notesFtsEntityInsertionAdapter;

  final InsertionAdapter<SermonNoteAttachmentEntity>
  _sermonNoteAttachmentEntityInsertionAdapter;

  @override
  Future<List<SermonNoteEntity>> findAllActive() async {
    return _queryAdapter.queryList(
      'SELECT * FROM sermon_notes WHERE deleted_at IS NULL ORDER BY sermon_date DESC',
      mapper: (Map<String, Object?> row) => SermonNoteEntity(
        id: row['id'] as String,
        title: row['title'] as String,
        sermonDate: row['sermon_date'] as String,
        version: row['version'] as int,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        gatheringId: row['gathering_id'] as String?,
        seriesId: row['series_id'] as String?,
        preacherId: row['preacher_id'] as String?,
        filePath: row['file_path'] as String?,
        contentHash: row['content_hash'] as String?,
        plainText: row['plain_text'] as String?,
        syncStatus: row['sync_status'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
    );
  }

  @override
  Future<SermonNoteEntity?> findById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM sermon_notes WHERE id = ?1',
      mapper: (Map<String, Object?> row) => SermonNoteEntity(
        id: row['id'] as String,
        title: row['title'] as String,
        sermonDate: row['sermon_date'] as String,
        version: row['version'] as int,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        gatheringId: row['gathering_id'] as String?,
        seriesId: row['series_id'] as String?,
        preacherId: row['preacher_id'] as String?,
        filePath: row['file_path'] as String?,
        contentHash: row['content_hash'] as String?,
        plainText: row['plain_text'] as String?,
        syncStatus: row['sync_status'] as String?,
        deletedAt: row['deleted_at'] as String?,
      ),
      arguments: [id],
    );
  }

  @override
  Future<List<NoteVerseEntity>> findVersesByNoteId(String noteId) async {
    return _queryAdapter.queryList(
      'SELECT * FROM note_verses WHERE note_id = ?1',
      mapper: (Map<String, Object?> row) => NoteVerseEntity(
        id: row['id'] as String,
        noteId: row['note_id'] as String,
        translation: row['translation'] as String,
        bookId: row['book_id'] as int,
        chapter: row['chapter'] as int,
        verseStart: row['verse_start'] as int,
        displayRef: row['display_ref'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        verseEnd: row['verse_end'] as int?,
      ),
      arguments: [noteId],
    );
  }

  @override
  Future<NotesFtsEntity?> findFtsByNoteId(String noteId) async {
    return _queryAdapter.query(
      'SELECT * FROM notes_fts WHERE note_id = ?1',
      mapper: (Map<String, Object?> row) => NotesFtsEntity(
        noteId: row['note_id'] as String,
        title: row['title'] as String?,
        preacherName: row['preacher_name'] as String?,
        plainText: row['plain_text'] as String?,
      ),
      arguments: [noteId],
    );
  }

  @override
  Future<List<NotesFtsEntity>> searchFts(String pattern) async {
    return _queryAdapter.queryList(
      'SELECT * FROM notes_fts WHERE LOWER(COALESCE(title, \'\')) LIKE ?1 OR LOWER(COALESCE(preacher_name, \'\')) LIKE ?1 OR LOWER(COALESCE(plain_text, \'\')) LIKE ?1',
      mapper: (Map<String, Object?> row) => NotesFtsEntity(
        noteId: row['note_id'] as String,
        title: row['title'] as String?,
        preacherName: row['preacher_name'] as String?,
        plainText: row['plain_text'] as String?,
      ),
      arguments: [pattern],
    );
  }

  @override
  Future<List<SermonNoteAttachmentEntity>> findAttachmentsByNoteId(
    String noteId,
  ) async {
    return _queryAdapter.queryList(
      'SELECT * FROM note_attachments WHERE note_id = ?1 AND deleted_at IS NULL',
      mapper: (Map<String, Object?> row) => SermonNoteAttachmentEntity(
        id: row['id'] as String,
        noteId: row['note_id'] as String,
        fileName: row['file_name'] as String,
        mimeType: row['mime_type'] as String,
        fileSize: row['file_size'] as int,
        storagePath: row['storage_path'] as String,
        checksumSha256: row['checksum_sha256'] as String,
        status: row['status'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        deletedAt: row['deleted_at'] as String?,
      ),
      arguments: [noteId],
    );
  }

  @override
  Future<void> upsertNote(SermonNoteEntity entity) async {
    await _sermonNoteEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertNotes(List<SermonNoteEntity> entities) async {
    await _sermonNoteEntityInsertionAdapter.insertList(
      entities,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertNoteVerse(NoteVerseEntity entity) async {
    await _noteVerseEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertNotesFts(NotesFtsEntity entity) async {
    await _notesFtsEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertAttachment(SermonNoteAttachmentEntity entity) async {
    await _sermonNoteAttachmentEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }
}

class _$BibleRepository extends BibleRepository {
  _$BibleRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _bibleVerseEntityInsertionAdapter = InsertionAdapter(
        database,
        'bible_verses',
        (BibleVerseEntity item) => <String, Object?>{
          'id': item.id,
          'translation': item.translation,
          'book_id': item.bookId,
          'book_name': item.bookName,
          'chapter': item.chapter,
          'verse': item.verse,
          'text': item.text,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
        },
      ),
      _bibleFtsEntityInsertionAdapter = InsertionAdapter(
        database,
        'bible_fts',
        (BibleFtsEntity item) => <String, Object?>{
          'verse_id': item.verseId,
          'translation': item.translation,
          'display_ref': item.displayRef,
          'text': item.text,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<BibleVerseEntity> _bibleVerseEntityInsertionAdapter;

  final InsertionAdapter<BibleFtsEntity> _bibleFtsEntityInsertionAdapter;

  @override
  Future<List<BibleVerseEntity>> findChapter(
    String translation,
    int bookId,
    int chapter,
  ) async {
    return _queryAdapter.queryList(
      'SELECT * FROM bible_verses WHERE translation = ?1 AND book_id = ?2 AND chapter = ?3 ORDER BY verse ASC',
      mapper: (Map<String, Object?> row) => BibleVerseEntity(
        id: row['id'] as String,
        translation: row['translation'] as String,
        bookId: row['book_id'] as int,
        bookName: row['book_name'] as String,
        chapter: row['chapter'] as int,
        verse: row['verse'] as int,
        text: row['text'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
      ),
      arguments: [translation, bookId, chapter],
    );
  }

  @override
  Future<BibleFtsEntity?> findFtsByVerseId(String verseId) async {
    return _queryAdapter.query(
      'SELECT * FROM bible_fts WHERE verse_id = ?1',
      mapper: (Map<String, Object?> row) => BibleFtsEntity(
        verseId: row['verse_id'] as String,
        translation: row['translation'] as String,
        displayRef: row['display_ref'] as String,
        text: row['text'] as String,
      ),
      arguments: [verseId],
    );
  }

  @override
  Future<List<BibleFtsEntity>> searchFts(String pattern) async {
    return _queryAdapter.queryList(
      'SELECT * FROM bible_fts WHERE LOWER(display_ref) LIKE ?1 OR LOWER(text) LIKE ?1 OR LOWER(translation) LIKE ?1',
      mapper: (Map<String, Object?> row) => BibleFtsEntity(
        verseId: row['verse_id'] as String,
        translation: row['translation'] as String,
        displayRef: row['display_ref'] as String,
        text: row['text'] as String,
      ),
      arguments: [pattern],
    );
  }

  @override
  Future<void> upsertVerse(BibleVerseEntity entity) async {
    await _bibleVerseEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }

  @override
  Future<void> upsertFts(BibleFtsEntity entity) async {
    await _bibleFtsEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }
}

class _$SyncOutboxRepository extends SyncOutboxRepository {
  _$SyncOutboxRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _syncOutboxEntityInsertionAdapter = InsertionAdapter(
        database,
        'sync_outboxes',
        (SyncOutboxEntity item) => <String, Object?>{
          'id': item.id,
          'entity_type': item.entityType,
          'entity_id': item.entityId,
          'operation': item.operation,
          'queued_at': item.queuedAt,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SyncOutboxEntity> _syncOutboxEntityInsertionAdapter;

  @override
  Future<List<SyncOutboxEntity>> findPending() async {
    return _queryAdapter.queryList(
      'SELECT * FROM sync_outboxes ORDER BY queued_at ASC',
      mapper: (Map<String, Object?> row) => SyncOutboxEntity(
        id: row['id'] as String,
        entityType: row['entity_type'] as String,
        entityId: row['entity_id'] as String,
        operation: row['operation'] as String,
        queuedAt: row['queued_at'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
      ),
    );
  }

  @override
  Future<void> deleteById(String id) async {
    await _queryAdapter.queryNoReturn(
      'DELETE FROM sync_outboxes WHERE id = ?1',
      arguments: [id],
    );
  }

  @override
  Future<void> enqueue(SyncOutboxEntity entity) async {
    await _syncOutboxEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }
}

class _$SermonNoteDraftRepository extends SermonNoteDraftRepository {
  _$SermonNoteDraftRepository(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _sermonNoteDraftEntityInsertionAdapter = InsertionAdapter(
        database,
        'sermon_note_drafts',
        (SermonNoteDraftEntity item) => <String, Object?>{
          'id': item.id,
          'note_id': item.noteId,
          'gathering_id': item.gatheringId,
          'series_id': item.seriesId,
          'preacher_id': item.preacherId,
          'title': item.title,
          'sermon_date': item.sermonDate,
          'content_json': item.contentJson,
          'plain_text': item.plainText,
          'tags': item.tags,
          'verses': item.verses,
          'last_saved_at': item.lastSavedAt,
          'created_at': item.createdAt,
          'updated_at': item.updatedAt,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SermonNoteDraftEntity>
  _sermonNoteDraftEntityInsertionAdapter;

  @override
  Future<List<SermonNoteDraftEntity>> findAll() async {
    return _queryAdapter.queryList(
      'SELECT * FROM sermon_note_drafts ORDER BY last_saved_at DESC',
      mapper: (Map<String, Object?> row) => SermonNoteDraftEntity(
        id: row['id'] as String,
        title: row['title'] as String,
        contentJson: row['content_json'] as String,
        plainText: row['plain_text'] as String,
        tags: row['tags'] as String,
        verses: row['verses'] as String,
        lastSavedAt: row['last_saved_at'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        noteId: row['note_id'] as String?,
        gatheringId: row['gathering_id'] as String?,
        seriesId: row['series_id'] as String?,
        preacherId: row['preacher_id'] as String?,
        sermonDate: row['sermon_date'] as String?,
      ),
    );
  }

  @override
  Future<SermonNoteDraftEntity?> findById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM sermon_note_drafts WHERE id = ?1',
      mapper: (Map<String, Object?> row) => SermonNoteDraftEntity(
        id: row['id'] as String,
        title: row['title'] as String,
        contentJson: row['content_json'] as String,
        plainText: row['plain_text'] as String,
        tags: row['tags'] as String,
        verses: row['verses'] as String,
        lastSavedAt: row['last_saved_at'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        noteId: row['note_id'] as String?,
        gatheringId: row['gathering_id'] as String?,
        seriesId: row['series_id'] as String?,
        preacherId: row['preacher_id'] as String?,
        sermonDate: row['sermon_date'] as String?,
      ),
      arguments: [id],
    );
  }

  @override
  Future<SermonNoteDraftEntity?> findByNoteId(String noteId) async {
    return _queryAdapter.query(
      'SELECT * FROM sermon_note_drafts WHERE note_id = ?1',
      mapper: (Map<String, Object?> row) => SermonNoteDraftEntity(
        id: row['id'] as String,
        title: row['title'] as String,
        contentJson: row['content_json'] as String,
        plainText: row['plain_text'] as String,
        tags: row['tags'] as String,
        verses: row['verses'] as String,
        lastSavedAt: row['last_saved_at'] as String,
        createdAt: row['created_at'] as String,
        updatedAt: row['updated_at'] as String,
        noteId: row['note_id'] as String?,
        gatheringId: row['gathering_id'] as String?,
        seriesId: row['series_id'] as String?,
        preacherId: row['preacher_id'] as String?,
        sermonDate: row['sermon_date'] as String?,
      ),
      arguments: [noteId],
    );
  }

  @override
  Future<void> deleteById(String id) async {
    await _queryAdapter.queryNoReturn(
      'DELETE FROM sermon_note_drafts WHERE id = ?1',
      arguments: [id],
    );
  }

  @override
  Future<void> deleteByNoteId(String noteId) async {
    await _queryAdapter.queryNoReturn(
      'DELETE FROM sermon_note_drafts WHERE note_id = ?1',
      arguments: [noteId],
    );
  }

  @override
  Future<void> upsert(SermonNoteDraftEntity entity) async {
    await _sermonNoteDraftEntityInsertionAdapter.insert(
      entity,
      OnConflictStrategy.replace,
    );
  }
}
