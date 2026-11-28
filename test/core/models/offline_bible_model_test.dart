import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/models/offline_bible_model.dart';

void main() {
  group('OfflineBibleModel', () {
    test('defaults isDownloaded to true and supports JSON round-trip', () {
      const model = OfflineBibleModel(
        code: 'KJV',
        name: 'King James Version',
        sizeLabel: '4.2 MB',
      );

      expect(model.isDownloaded, isTrue);

      final json = model.toJson();
      expect(json['size_label'], '4.2 MB');
      expect(json['is_downloaded'], isTrue);

      final decoded = OfflineBibleModel.fromJson(json);
      expect(decoded, model);
    });
  });
}
