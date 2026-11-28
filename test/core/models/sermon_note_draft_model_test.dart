import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/core/models/sermon_note_draft_model.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('SermonNoteDraftModel', () {
    final now = DateTime.utc(2026, 11, 28, 9);
    final draftId = UuidValue.fromString(
      '0193748a-4e20-7b1c-8f30-1234567890af',
    );
    final noteId = UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ab');

    test('distinguishes new drafts from edits of existing notes', () {
      final newDraft = SermonNoteDraftModel(
        id: draftId,
        lastSavedAt: now,
        createdAt: now,
        updatedAt: now,
      );
      final existingEditDraft = newDraft.copyWith(noteId: noteId);

      expect(newDraft.isEditingExistingNote, isFalse);
      expect(existingEditDraft.isEditingExistingNote, isTrue);
    });

    test('serializes tags and verses as JSON strings for SQLite', () {
      final draft = SermonNoteDraftModel(
        id: draftId,
        noteId: noteId,
        title: 'Sunday draft',
        contentJson: '{"ops":[{"insert":"Hello"}]}',
        plainText: 'Hello',
        tags: const ['grace', 'sermon'],
        verses: [
          NoteVerseModel(
            id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890b0'),
            noteId: noteId,
            translation: 'ESV',
            bookId: 43,
            chapter: 3,
            verseStart: 16,
            displayRef: 'John 3:16',
            createdAt: now,
            updatedAt: now,
          ),
        ],
        lastSavedAt: now,
        createdAt: now,
        updatedAt: now,
      );

      final json = draft.toJson();

      expect(json['tags'], isA<String>());
      expect(json['verses'], isA<String>());
      expect(SermonNoteDraftModel.fromJson(json), draft);
    });
  });
}
