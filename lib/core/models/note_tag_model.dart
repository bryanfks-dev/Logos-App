import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:logos/core/models/tag_model.dart';
import 'package:uuid/uuid_value.dart';

part 'note_tag_model.freezed.dart';
part 'note_tag_model.g.dart';

@freezed
abstract class NoteTagModel with _$NoteTagModel {
  const factory({
    @UuidValueConverter() required UuidValue noteId,
    @UuidValueConverter() required UuidValue tagId,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SermonNoteModel? note,
    @JsonKey(includeFromJson: false, includeToJson: false) TagModel? tag,
  }) = _NoteTagModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$NoteTagModelFromJson(json);
}
