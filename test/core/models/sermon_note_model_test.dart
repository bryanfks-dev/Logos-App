import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:logos/core/models/sermon_note_attachment_model.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('SermonNoteModel', () {
    final now = DateTime.utc(2026, 11, 28, 9);
    final noteId = UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ab');

    test('serializes snake_case columns and skips relation fields', () {
      final note = SermonNoteModel(
        id: noteId,
        title: 'A love that reaches first',
        sermonDate: now,
        createdAt: now,
        updatedAt: now,
        contentHash: 'abc123',
        plainText: 'Grace meets us before we have the words.',
        contentJson: '{"ops":[]}',
        preacher: PreacherModel(
          id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ad'),
          name: 'Ps. Daniel Hart',
          createdAt: now,
          updatedAt: now,
        ),
      );

      final json = note.toJson();

      expect(json['id'], noteId.uuid);
      expect(json['sermon_date'], now.toIso8601String());
      expect(json['content_hash'], 'abc123');
      expect(json['plain_text'], 'Grace meets us before we have the words.');
      expect(json['version'], 1);
      expect(json.containsKey('content_json'), isFalse);
      expect(json.containsKey('preacher'), isFalse);

      final roundTripped = SermonNoteModel.fromJson(json);
      expect(roundTripped.id, note.id);
      expect(roundTripped.title, note.title);
      expect(roundTripped.preacher, isNull);
    });

    test('hasConflictWith mirrors backend version and hash check', () {
      final local = SermonNoteModel(
        id: noteId,
        title: 'Local',
        sermonDate: now,
        createdAt: now,
        updatedAt: now,
        version: 2,
        contentHash: 'hash-a',
      );
      final incomingSameHash = local.copyWith(version: 2);
      final incomingDifferentHash = local.copyWith(
        version: 2,
        contentHash: 'hash-b',
      );
      final incomingNewer = local.copyWith(version: 3, contentHash: 'hash-b');

      expect(local.hasConflictWith(null), isFalse);
      expect(local.hasConflictWith(incomingSameHash), isFalse);
      expect(local.hasConflictWith(incomingDifferentHash), isTrue);
      expect(local.hasConflictWith(incomingNewer), isFalse);
    });
  });

  group('SermonNoteAttachmentModel', () {
    final now = DateTime.utc(2026, 11, 28, 9);
    final attachment = SermonNoteAttachmentModel(
      id: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ae'),
      noteId: UuidValue.fromString('0193748a-4e20-7b1c-8f30-1234567890ab'),
      fileName: 'audio.m4a',
      mimeType: 'audio/mp4',
      fileSize: 2048,
      storagePath: '/notes/audio.m4a',
      checksumSha256: 'DEADBEEF',
      status: .uploaded,
      createdAt: now,
      updatedAt: now,
    );

    test('validates uploaded status and case-insensitive SHA-256 hash', () {
      expect(attachment.isFileUploaded(), isTrue);
      expect(attachment.isUploadedWithValidHash('deadbeef'), isTrue);
      expect(attachment.isUploadedWithValidHash('mismatch'), isFalse);
      expect(attachment.copyWith(status: .stored).isFileUploaded(), isFalse);
    });
  });
}
