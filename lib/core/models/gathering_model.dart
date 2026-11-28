import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'gathering_model.freezed.dart';
part 'gathering_model.g.dart';

@freezed
abstract class GatheringModel with _$GatheringModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? colorHex,
    @Default(0) int sortOrder,
    DateTime? deletedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<SermonNoteModel> sermonNotes,
  }) = _GatheringModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$GatheringModelFromJson(json);
}
