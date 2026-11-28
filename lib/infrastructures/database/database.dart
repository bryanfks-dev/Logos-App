import 'dart:async';

import 'package:froom/froom.dart' as froom show Database;
import 'package:froom/froom.dart' hide Database;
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
import 'package:logos/infrastructures/database/repositories/bible_repository.dart';
import 'package:logos/infrastructures/database/repositories/gathering_repository.dart';
import 'package:logos/infrastructures/database/repositories/preacher_repository.dart';
import 'package:logos/infrastructures/database/repositories/sermon_note_draft_repository.dart';
import 'package:logos/infrastructures/database/repositories/sermon_note_repository.dart';
import 'package:logos/infrastructures/database/repositories/sermon_series_repository.dart';
import 'package:logos/infrastructures/database/repositories/sync_outbox_repository.dart';
import 'package:logos/infrastructures/database/repositories/tag_repository.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

part 'database.g.dart';

@froom.Database(
  version: 1,
  entities: [
    GatheringEntity,
    SermonSeriesEntity,
    PreacherEntity,
    TagEntity,
    SermonNoteEntity,
    NoteTagEntity,
    NoteVerseEntity,
    NotesFtsEntity,
    BibleVerseEntity,
    BibleFtsEntity,
    SyncOutboxEntity,
    SermonNoteAttachmentEntity,
    SermonNoteDraftEntity,
  ],
)
abstract class Database extends FroomDatabase {
  GatheringRepository get gatheringRepository;
  SermonSeriesRepository get sermonSeriesRepository;
  PreacherRepository get preacherRepository;
  TagRepository get tagRepository;
  SermonNoteRepository get sermonNoteRepository;
  BibleRepository get bibleRepository;
  SyncOutboxRepository get syncOutboxRepository;
  SermonNoteDraftRepository get sermonNoteDraftRepository;
}
