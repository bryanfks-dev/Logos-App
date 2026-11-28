import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logos/core/enums/search_result_source.dart';

part 'search_result_model.freezed.dart';

@freezed
abstract class SearchResultModel with _$SearchResultModel {
  const factory({
    required String id,
    required SearchResultSource source,
    required String title,
    required String matchedContent,
    String? noteId,
    String? verseId,
    String? dateLabel,
    String? speaker,
    String? series,
    String? category,
    String? scriptureReference,
    @Default(<String>[]) List<String> scriptureReferences,
    @Default(1) int matchCount,
    @Default(false) bool isRecent,
  }) = _SearchResultModel;
}
