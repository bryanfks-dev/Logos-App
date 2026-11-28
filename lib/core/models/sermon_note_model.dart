import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/gathering_model.dart';
import 'package:logos/core/models/note_tag_model.dart';
import 'package:logos/core/models/note_verse_model.dart';
import 'package:logos/core/models/notes_fts_model.dart';
import 'package:logos/core/models/preacher_model.dart';
import 'package:logos/core/models/sermon_note_attachment_model.dart';
import 'package:logos/core/models/sermon_series_model.dart';
import 'package:logos/core/models/tag_model.dart';
import 'package:uuid/uuid_value.dart';

part 'sermon_note_model.freezed.dart';
part 'sermon_note_model.g.dart';

@freezed
abstract class SermonNoteModel with _$SermonNoteModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String title,
    required DateTime sermonDate,
    required DateTime createdAt,
    required DateTime updatedAt,
    @NullableUuidValueConverter() UuidValue? gatheringId,
    @NullableUuidValueConverter() UuidValue? seriesId,
    @NullableUuidValueConverter() UuidValue? preacherId,
    String? filePath,
    String? contentHash,
    String? plainText,
    @Default(1) int version,
    String? syncStatus,
    DateTime? deletedAt,
    @JsonKey(includeFromJson: false, includeToJson: false) String? contentJson,
    @JsonKey(includeFromJson: false, includeToJson: false)
    GatheringModel? gathering,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SermonSeriesModel? series,
    @JsonKey(includeFromJson: false, includeToJson: false)
    PreacherModel? preacher,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<TagModel> tags,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<NoteTagModel> noteTags,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<NoteVerseModel> verses,
    @JsonKey(includeFromJson: false, includeToJson: false) NotesFtsModel? fts,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<SermonNoteAttachmentModel> attachments,
  }) = _SermonNoteModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$SermonNoteModelFromJson(json);

  bool hasConflictWith(SermonNoteModel? incoming) {
    if (incoming == null) {
      return false;
    }

    return version >= incoming.version && contentHash != incoming.contentHash;
  }
}
