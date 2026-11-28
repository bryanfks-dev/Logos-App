import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'note_verse_model.freezed.dart';
part 'note_verse_model.g.dart';

@freezed
abstract class NoteVerseModel with _$NoteVerseModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    @UuidValueConverter() required UuidValue noteId,
    required String translation,
    required int bookId,
    required int chapter,
    required int verseStart,
    required String displayRef,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? verseEnd,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SermonNoteModel? note,
  }) = _NoteVerseModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$NoteVerseModelFromJson(json);
}
