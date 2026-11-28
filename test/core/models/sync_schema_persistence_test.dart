import 'dart:io';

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
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:uuid/uuid.dart';

void main() {
  sqfliteFfiInit();

  group('SQLite schema & persistence parity', () {
    late Database db;

    setUp(() async {
      db = await databaseFactoryFfi.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 1,
          onConfigure: (database) async {
            await database.execute('PRAGMA foreign_keys = ON');
          },
        ),
      );

      final schemaSql = File('assets/database/schema.sql').readAsStringSync();
      for (final statement in schemaSql.split(';')) {
        final trimmed = statement.trim();
        if (trimmed.isEmpty) {
          continue;
        }
        await db.execute(trimmed);
      }
    });

    tearDown(() async {
      await db.close();
    });

    test('inserts and round-trips all 13 entity tables cleanly', () async {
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
        title: 'A love that reaches first (draft)',
        sermonDate: now,
        contentJson: '{"ops":[]}',
        plainText: 'Draft text',
        tags: const ['grace'],
        verses: [noteVerse],
        lastSavedAt: now,
        createdAt: now,
        updatedAt: now,
      );

      await db.insert('gatherings', gathering.toJson());
      await db.insert('sermon_series', series.toJson());
      await db.insert('preachers', preacher.toJson());
      await db.insert('tags', tag.toJson());
      await db.insert('sermon_notes', note.toJson());
      await db.insert('note_tags', noteTag.toJson());
      await db.insert('note_verses', noteVerse.toJson());
      await db.insert('notes_fts', notesFts.toJson());
      await db.insert('bible_verses', bibleVerse.toJson());
      await db.insert('bible_fts', bibleFts.toJson());
      await db.insert('sync_outboxes', outbox.toJson());
      await db.insert('note_attachments', attachment.toJson());
      await db.insert('sermon_note_drafts', draft.toJson());

      expect(
        GatheringModel.fromJson((await db.query('gatherings')).single),
        gathering,
      );
      expect(
        SermonSeriesModel.fromJson((await db.query('sermon_series')).single),
        series,
      );
      expect(
        PreacherModel.fromJson((await db.query('preachers')).single),
        preacher,
      );
      expect(TagModel.fromJson((await db.query('tags')).single), tag);
      expect(
        SermonNoteModel.fromJson((await db.query('sermon_notes')).single),
        note,
      );
      expect(
        NoteTagModel.fromJson((await db.query('note_tags')).single),
        noteTag,
      );
      expect(
        NoteVerseModel.fromJson((await db.query('note_verses')).single),
        noteVerse,
      );
      expect(
        NotesFtsModel.fromJson((await db.query('notes_fts')).single),
        notesFts,
      );
      expect(
        BibleVerseModel.fromJson((await db.query('bible_verses')).single),
        bibleVerse,
      );
      expect(
        BibleFtsModel.fromJson((await db.query('bible_fts')).single),
        bibleFts,
      );
      expect(
        SyncOutboxModel.fromJson((await db.query('sync_outboxes')).single),
        outbox,
      );
      expect(
        SermonNoteAttachmentModel.fromJson(
          (await db.query('note_attachments')).single,
        ),
        attachment,
      );
      expect(
        SermonNoteDraftModel.fromJson(
          (await db.query('sermon_note_drafts')).single,
        ),
        draft,
      );
    });
  });
}
