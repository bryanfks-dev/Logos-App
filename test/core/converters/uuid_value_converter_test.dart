import 'package:flutter_test/flutter_test.dart';
import 'package:logos/core/converters/uuid_value_converter.dart';
import 'package:uuid/uuid.dart';

void main() {
  group('UuidValueConverter', () {
    const converter = UuidValueConverter();

    test('round-trips UuidValue to canonical string and back', () {
      const uuidString = '0193748a-4e20-7b1c-8f30-1234567890ab';
      final value = UuidValue.fromString(uuidString);

      expect(converter.toJson(value), uuidString);
      expect(converter.fromJson(uuidString), value);
    });
  });

  group('NullableUuidValueConverter', () {
    const converter = NullableUuidValueConverter();

    test('returns null for null or empty strings', () {
      expect(converter.fromJson(null), isNull);
      expect(converter.fromJson(''), isNull);
      expect(converter.toJson(null), isNull);
    });

    test('round-trips non-null UuidValue values', () {
      const uuidString = '0193748a-4e20-7b1c-8f30-1234567890ab';
      final value = UuidValue.fromString(uuidString);

      expect(converter.toJson(value), uuidString);
      expect(converter.fromJson(uuidString), value);
    });
  });
}
