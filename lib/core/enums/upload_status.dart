import 'package:json_annotation/json_annotation.dart';

enum UploadStatus {
  @JsonValue('stored')
  stored(value: 'stored'),
  @JsonValue('processing')
  processing(value: 'processing'),
  @JsonValue('uploaded')
  uploaded(value: 'uploaded');

  new({required this.value});

  final String value;

  static UploadStatus fromValue(String value) => switch (value) {
    'stored' => .stored,
    'processing' => .processing,
    'uploaded' => .uploaded,
    _ => throw ArgumentError.value(value, 'value', 'Unknown UploadStatus'),
  };
}
