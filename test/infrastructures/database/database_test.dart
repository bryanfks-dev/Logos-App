import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/bible_fts_model.dart';
import 'package:logos/core/models/bible_verse_model.dart';
import 'package:logos/core/models/gathering_model.dart';
import 'package:logos/core/models/note_tag_model.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:logos/core/models/sermon_note_attachment_model.dart';
import 'package:logos/core/models/sermon_note_draft_model.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:logos/core/models/sermon_series_model.dart';
import 'package:logos/core/models/sync_outbox_model.dart';
import 'package:logos/core/models/tag_model.dart';
import 'package:logos/infrastructures/database/database.dart';
import 'package:logos/infrastructures/database/entities/bible_fts_entity.dart';
import 'package:logos/infrastructures/database/entities/bible_verse_entity.dart';
import 'package:logos/infrastructures/database/entities/gathering_entity.dart';
import 'package:logos/infrastructures/database/entities/note_tag_entity.dart';
import 'package:logos/infrastructures/database/entities/note_verse_entity.dart';
import 'package:logos/infrastructures/database/entities/notes_fts_entity.dart';
import 'package:logos/infrastructures/database/entities/preacher_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_attachment_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_draft_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_note_entity.dart';
import 'package:logos/infrastructures/database/entities/sermon_series_entity.dart';
import 'package:logos/infrastructures/database/entities/sync_outbox_entity.dart';
import 'package:logos/infrastructures/database/entities/tag_entity.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart' hide Database;
import 'package:uuid/uuid.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  group('Database Froom ORM', () {
    late Database database;

    setUp(() async {
      database = await $FroomDatabase.inMemoryDatabaseBuilder().build();
    });

    tearDown(() async {
      await database.close();
    });

    test('persists and maps all 13 Froom entities and draft records', () async {
      final now = DateTime.utc(2026, 11, 28, 9);
      final gathering = GatheringModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000001'),
        name: 'Sunday Service',
        colorHex: '#1447E6',
        sortOrder: 1,
        createdAt: now,
        updatedAt: now,
      );
      final series = SermonSeriesModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000002'),
        name: 'First Grace',
        description: 'Gospel foundations',
        createdAt: now,
        updatedAt: now,
      );
      final preacher = PreacherModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000003'),
        name: 'Ps. Daniel Hart',
        churchName: 'Grace Chapel',
        createdAt: now,
        updatedAt: now,
      );
      final tag = TagModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000004'),
        name: 'grace',
        createdAt: now,
        updatedAt: now,
      );
      final note = SermonNoteModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000005'),
        gatheringId: gathering.id,
        seriesId: series.id,
        preacherId: preacher.id,
        title: 'A love that reaches first',
        sermonDate: now,
        plainText: 'Grace meets us before we have the words.',
        contentHash: 'hash123',
        syncStatus: 'synced',
        createdAt: now,
        updatedAt: now,
      );
      final noteTag = NoteTagModel(
        noteId: note.id,
        tagId: tag.id,
        createdAt: now,
        updatedAt: now,
      );
      final noteVerse = NoteVerseModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000006'),
        noteId: note.id,
        translation: 'ESV',
        bookId: 43,
        chapter: 3,
        verseStart: 16,
        displayRef: 'John 3:16',
        createdAt: now,
        updatedAt: now,
      );
      final notesFts = NotesFtsModel(
        noteId: note.id,
        title: note.title,
        preacherName: preacher.name,
        plainText: note.plainText,
      );
      final bibleVerse = BibleVerseModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000007'),
        translation: 'ESV',
        bookId: 43,
        bookName: 'John',
        chapter: 3,
        verse: 16,
        text: 'For God so loved the world...',
        createdAt: now,
        updatedAt: now,
      );
      final bibleFts = BibleFtsModel(
        verseId: bibleVerse.id,
        translation: bibleVerse.translation,
        displayRef: 'John 3:16',
        text: bibleVerse.text,
      );
      final outbox = SyncOutboxModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000008'),
        entityType: 'sermon_note',
        entityId: note.id,
        operation: 'upsert',
        queuedAt: now,
        createdAt: now,
        updatedAt: now,
      );
      final attachment = SermonNoteAttachmentModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000009'),
        noteId: note.id,
        fileName: 'recording.m4a',
        mimeType: 'audio/mp4',
        fileSize: 4096,
        storagePath: '/tmp/recording.m4a',
        checksumSha256: 'abc123',
        status: .uploaded,
        createdAt: now,
        updatedAt: now,
      );
      final draft = SermonNoteDraftModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-00000000000a'),
        noteId: note.id,
        gatheringId: gathering.id,
        seriesId: series.id,
        preacherId: preacher.id,
        title: 'Draft title',
        sermonDate: now,
        contentJson: '{"ops":[]}',
        plainText: 'Draft text',
        tags: const ['grace'],
        verses: [noteVerse],
        lastSavedAt: now,
        createdAt: now,
        updatedAt: now,
      );

      await database.gatheringRepository.upsert(
        GatheringEntity.fromModel(gathering),
      );
      await database.sermonSeriesRepository.upsert(
        SermonSeriesEntity.fromModel(series),
      );
      await database.preacherRepository.upsert(
        PreacherEntity.fromModel(preacher),
      );
      await database.tagRepository.upsertTag(TagEntity.fromModel(tag));
      await database.sermonNoteRepository.upsertNote(
        SermonNoteEntity.fromModel(note),
      );
      await database.tagRepository.upsertNoteTag(
        NoteTagEntity.fromModel(noteTag),
      );
      await database.sermonNoteRepository.upsertNoteVerse(
        NoteVerseEntity.fromModel(noteVerse),
      );
      await database.sermonNoteRepository.upsertNotesFts(
        NotesFtsEntity.fromModel(notesFts),
      );
      await database.bibleRepository.upsertVerse(
        BibleVerseEntity.fromModel(bibleVerse),
      );
      await database.bibleRepository.upsertFts(
        BibleFtsEntity.fromModel(bibleFts),
      );
      await database.syncOutboxRepository.enqueue(
        SyncOutboxEntity.fromModel(outbox),
      );
      await database.sermonNoteRepository.upsertAttachment(
        SermonNoteAttachmentEntity.fromModel(attachment),
      );
      await database.sermonNoteDraftRepository.upsert(
        SermonNoteDraftEntity.fromModel(draft),
      );

      expect(
        (await database.gatheringRepository.findById(gathering.id.uuid))
            ?.toModel(),
        gathering,
      );
      expect(
        (await database.sermonSeriesRepository.findById(series.id.uuid))
            ?.toModel(),
        series,
      );
      expect(
        (await database.preacherRepository.findById(preacher.id.uuid))
            ?.toModel(),
        preacher,
      );
      expect(
        (await database.tagRepository.findById(tag.id.uuid))?.toModel(),
        tag,
      );
      expect(
        (await database.sermonNoteRepository.findById(note.id.uuid))?.toModel(),
        note,
      );
      expect(
        (await database.tagRepository.findNoteTagsByNoteId(note.id.uuid)).single
            .toModel(),
        noteTag,
      );
      expect(
        (await database.sermonNoteRepository.findVersesByNoteId(note.id.uuid))
            .single
            .toModel(),
        noteVerse,
      );
      expect(
        (await database.sermonNoteRepository.findFtsByNoteId(note.id.uuid))
            ?.toModel(),
        notesFts,
      );
      expect(
        (await database.bibleRepository.findChapter(
          'ESV',
          43,
          3,
        )).single.toModel(),
        bibleVerse,
      );
      expect(
        (await database.bibleRepository.findFtsByVerseId(bibleVerse.id.uuid))
            ?.toModel(),
        bibleFts,
      );
      expect(
        (await database.syncOutboxRepository.findPending()).single.toModel(),
        outbox,
      );
      expect(
        (await database.sermonNoteRepository.findAttachmentsByNoteId(
          note.id.uuid,
        )).single.toModel(),
        attachment,
      );
      expect(
        (await database.sermonNoteDraftRepository.findByNoteId(note.id.uuid))
            ?.toModel(),
        draft,
      );
    });

    test(
      'supports unsaved draft with null note_id and deletes cleanly',
      () async {
        final now = DateTime.utc(2026, 11, 28, 10);
        final standaloneDraft = SermonNoteDraftModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-00000000000b'),
          title: 'Standalone draft',
          plainText: 'Unsaved sermon notes',
          lastSavedAt: now,
          createdAt: now,
          updatedAt: now,
        );

        await database.sermonNoteDraftRepository.upsert(
          SermonNoteDraftEntity.fromModel(standaloneDraft),
        );
        final loaded = await database.sermonNoteDraftRepository.findById(
          standaloneDraft.id.uuid,
        );
        expect(loaded?.toModel(), standaloneDraft);

        await database.sermonNoteDraftRepository.deleteById(
          standaloneDraft.id.uuid,
        );
        expect(
          await database.sermonNoteDraftRepository.findById(
            standaloneDraft.id.uuid,
          ),
          isNull,
        );
      },
    );

    test('searches notes_fts and bible_fts by keyword pattern', () async {
      final now = DateTime.utc(2026, 11, 28, 11);
      final note = SermonNoteModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000010'),
        title: 'A love that reaches first',
        sermonDate: now,
        plainText: 'Grace meets us first.',
        createdAt: now,
        updatedAt: now,
      );
      final notesFts = NotesFtsModel(
        noteId: note.id,
        title: note.title,
        preacherName: 'Ps. Daniel Hart',
        plainText: 'We respond to love, not earn it.',
      );
      final verse = BibleVerseModel(
        id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-000000000011'),
        translation: 'KJV',
        bookId: 49,
        bookName: 'Ephesians',
        chapter: 3,
        verse: 17,
        text: 'That ye, being rooted and grounded in love...',
        createdAt: now,
        updatedAt: now,
      );
      final bibleFts = BibleFtsModel(
        verseId: verse.id,
        translation: verse.translation,
        displayRef: 'Ephesians 3:17',
        text: verse.text,
      );

      await database.sermonNoteRepository.upsertNote(
        SermonNoteEntity.fromModel(note),
      );
      await database.sermonNoteRepository.upsertNotesFts(
        NotesFtsEntity.fromModel(notesFts),
      );
      await database.bibleRepository.upsertVerse(
        BibleVerseEntity.fromModel(verse),
      );
      await database.bibleRepository.upsertFts(
        BibleFtsEntity.fromModel(bibleFts),
      );

      final matchedNotes = await database.sermonNoteRepository.searchFts(
        '%love%',
      );
      final matchedVerses = await database.bibleRepository.searchFts('%love%');

      expect(matchedNotes, hasLength(1));
      expect(matchedNotes.single.toModel(), notesFts);
      expect(matchedVerses, hasLength(1));
      expect(matchedVerses.single.toModel(), bibleFts);
    });
  });
}
