import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'preacher_model.freezed.dart';
part 'preacher_model.g.dart';

@freezed
abstract class PreacherModel with _$PreacherModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? churchName,
    DateTime? deletedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<SermonNoteModel> sermonNotes,
  }) = _PreacherModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$PreacherModelFromJson(json);
}
