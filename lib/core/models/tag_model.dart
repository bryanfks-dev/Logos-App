import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/note_tag_model.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'tag_model.freezed.dart';
part 'tag_model.g.dart';

@freezed
abstract class TagModel with _$TagModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(0)
    int usageCount,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<SermonNoteModel> sermonNotes,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<NoteTagModel> noteTags,
  }) = _TagModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$TagModelFromJson(json);
}
