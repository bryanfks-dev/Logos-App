import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:logos/core/models/bible_fts_model.dart';
import 'package:uuid/uuid_value.dart';

part 'bible_verse_model.freezed.dart';
part 'bible_verse_model.g.dart';

@freezed
abstract class BibleVerseModel with _$BibleVerseModel {
  const factory({
    @UuidValueConverter() required UuidValue id,
    required String translation,
    required int bookId,
    required String bookName,
    required int chapter,
    required int verse,
    required String text,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    BibleFtsModel? bibleFts,
  }) = _BibleVerseModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$BibleVerseModelFromJson(json);
}
