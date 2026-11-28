import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';

void main() {
  group('Theme configuration', () {
    test('lightTheme configures expected colors and extensions', () {
      final theme = lightTheme;

      expect(theme.colors.brightness, Brightness.light);
      expect(theme.colors.primary, const Color(0xFF4A775E));
      expect(theme.colors.primaryForeground, const Color(0xFFF3F8F5));
      expect(theme.colors.secondary, const Color(0xFFE6EFEA));
      expect(theme.colors.secondaryForeground, const Color(0xFF4A775E));
      expect(theme.colors.app.success, const Color(0xFF00A300));
      expect(theme.style.sheetIllustrationHeight, 120);
      expect(
        theme.style.pagePadding,
        const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      );
    });

    test('darkTheme configures expected colors and extensions', () {
      final theme = darkTheme;

      expect(theme.colors.brightness, Brightness.dark);
      expect(theme.colors.primary, const Color(0xFF6F9E82));
      expect(theme.colors.primaryForeground, const Color(0xFF132219));
      expect(theme.colors.secondaryForeground, const Color(0xFF6F9E82));
      expect(theme.colors.app.warning, const Color(0xFF472F00));
      expect(theme.style.sheetIllustrationHeight, 120);
    });

    test('primary button foreground matches theme primaryForeground', () {
      final lightPrimaryText = lightTheme
          .buttonStyles
          .primary
          .md
          .contentStyle
          .textStyle
          .resolve(const {});
      final darkPrimaryText = darkTheme
          .buttonStyles
          .primary
          .md
          .contentStyle
          .textStyle
          .resolve(const {});

      expect(lightPrimaryText.color, lightColors.primaryForeground);
      expect(darkPrimaryText.color, darkColors.primaryForeground);
    });

    test('AppColors lerp returns self when other is null', () {
      final colors = lightColors.app;

      expect(colors.lerp(null, 0.5), same(colors));
    });

    test('AppStyle copyWith and lerp handle null and custom values', () {
      const style = AppStyle();
      final updated = style.copyWith(sheetIllustrationHeight: 200);

      expect(updated.sheetIllustrationHeight, 200);
      expect(style.lerp(null, 0.5), same(style));
      expect(style.lerp(updated, 0.5).sheetIllustrationHeight, 160);
    });

    test('Spacing defines monotonically increasing scale tokens', () {
      expect(Spacing.none, 0);
      expect(Spacing.dot, 1);
      expect(Spacing.xs3, 2);
      expect(Spacing.xs2, 4);
      expect(Spacing.xs, 6);
      expect(Spacing.sm, 8);
      expect(Spacing.md, 12);
      expect(Spacing.lg, 16);
      expect(Spacing.xl, 24);
    });
  });
}
