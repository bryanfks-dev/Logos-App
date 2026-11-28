import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/sermon_note_model.dart';
import 'package:uuid/uuid_value.dart';

part 'sermon_series_model.freezed.dart';
part 'sermon_series_model.g.dart';

@freezed
abstract class SermonSeriesModel with _$SermonSeriesModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String name,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? description,
    DateTime? deletedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<SermonNoteModel> sermonNotes,
  }) = _SermonSeriesModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$SermonSeriesModelFromJson(json);
}
