import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/json_list_converter.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:uuid/uuid_value.dart';

part 'sermon_note_draft_model.freezed.dart';
part 'sermon_note_draft_model.g.dart';

@freezed
abstract class SermonNoteDraftModel with _$SermonNoteDraftModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required DateTime lastSavedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    @NullableUuidValueConverter() UuidValue? noteId,
    @NullableUuidValueConverter() UuidValue? gatheringId,
    @NullableUuidValueConverter() UuidValue? seriesId,
    @NullableUuidValueConverter() UuidValue? preacherId,
    @Default('') String title,
    DateTime? sermonDate,
    @Default('') String contentJson,
    @Default('') String plainText,
    @StringListJsonConverter() @Default([]) List<String> tags,
    @NoteVerseListJsonConverter() @Default([]) List<NoteVerseModel> verses,
  }) = _SermonNoteDraftModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$SermonNoteDraftModelFromJson(json);

  bool get isEditingExistingNote => noteId != null;
}
