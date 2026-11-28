import 'package:freezed_annotation/freezed_annotation.dart';

part 'scripture_verse_model.freezed.dart';

@freezed
abstract class ScriptureVerseModel with _$ScriptureVerseModel {
  const factory({
    required String book,
    required int chapter,
    required int verse,
    required Map<String, String> textsByTranslation,
    @Default(true) bool isAvailableOffline,
  }) = _ScriptureVerseModel;

  const new _();

  String get reference => '$book $chapter:$verse';

  String textForTranslation(String translation) =>
      textsByTranslation[translation] ??
      textsByTranslation.values.firstOrNull ??
      '';
}
