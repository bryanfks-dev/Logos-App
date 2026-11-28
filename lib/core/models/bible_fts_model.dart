import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/bible_verse_model.dart';
import 'package:uuid/uuid_value.dart';

part 'bible_fts_model.freezed.dart';
part 'bible_fts_model.g.dart';

@freezed
abstract class BibleFtsModel with _$BibleFtsModel {
  const factory({
    @UuidValueConverter() required UuidValue verseId,
    required String translation,
    required String displayRef,
    required String text,
    @JsonKey(includeFromJson: false, includeToJson: false)
    BibleVerseModel? verse,
  }) = _BibleFtsModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$BibleFtsModelFromJson(json);
}
