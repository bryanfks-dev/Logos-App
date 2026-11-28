import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_bible_model.freezed.dart';
part 'offline_bible_model.g.dart';

@freezed
abstract class OfflineBibleModel with _$OfflineBibleModel {
  const factory({
    required String code,
    required String name,
    required String sizeLabel,
    @Default(true) bool isDownloaded,
  }) = _OfflineBibleModel;

  const new _();

  factory fromJson(Map<String, dynamic> json) =>
      _$OfflineBibleModelFromJson(json);
}
