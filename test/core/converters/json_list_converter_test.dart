import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/converters/json_list_converter.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('StringListJsonConverter', () {
    const converter = StringListJsonConverter();

    test('returns empty list for empty or non-list JSON', () {
      expect(converter.fromJson(''), isEmpty);
      expect(converter.fromJson('   '), isEmpty);
      expect(converter.fromJson('{}'), isEmpty);
    });

    test('round-trips string lists cleanly', () {
      const tags = ['grace', 'hope', 'faith'];
      final encoded = converter.toJson(tags);

      expect(converter.fromJson(encoded), tags);
    });
  });

  group('NoteVerseListJsonConverter', () {
    const converter = NoteVerseListJsonConverter();

    test('returns empty list for empty or non-list JSON', () {
      expect(converter.fromJson(''), isEmpty);
      expect(converter.fromJson('{}'), isEmpty);
    });

    test('round-trips NoteVerseModel lists cleanly', () {
      final now = DateTime.utc(2026, 11, 28, 9);
      final verses = [
        NoteVerseModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ab'),
          noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ac'),
          translation: 'ESV',
          bookId: 43,
          chapter: 3,
          verseStart: 16,
          displayRef: 'John 3:16',
          createdAt: now,
          updatedAt: now,
        ),
      ];

      final encoded = converter.toJson(verses);
      expect(converter.fromJson(encoded), verses);
    });
  });
}
