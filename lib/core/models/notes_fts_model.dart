import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'notes_fts_model.freezed.dart';
part 'notes_fts_model.g.dart';

@freezed
abstract class NotesFtsModel with _$NotesFtsModel {
  const factory({
    @UuidValueConverter() required UuidValue noteId,
    String? title,
    String? preacherName,
    String? plainText,
    @JsonKey(includeFromJson: false, includeToJson: false)
    SermonNoteModel? note,
  }) = _NotesFtsModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$NotesFtsModelFromJson(json);
}
