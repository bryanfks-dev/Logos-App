import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showLanguagePickerSheet({
  required BuildContext context,
  required Locale? selectedLocale,
  required ValueChanged<Locale> onSelected,
}) {
  final title = context.translate(
    'syncSettings.preferences.languageTitle',
    fallback: 'Language',
  );
  final subtitle = context.translate(
    'syncSettings.preferences.languageSubtitle',
    fallback: 'Select app language',
  );
  final options = [
    _LanguageOption(
      locale: const Locale('en'),
      label: context.translate(
        'syncSettings.preferences.languageEnglish',
        fallback: 'English',
      ),
      icon: FLucideIcons.languages,
    ),
    _LanguageOption(
      locale: const Locale('id'),
      label: context.translate(
        'syncSettings.preferences.languageIndonesian',
        fallback: 'Bahasa Indonesia',
      ),
      icon: FLucideIcons.languages,
    ),
  ];

  return showFSheet<void>(
    context: context,
    side: .btt,
    mainAxisMaxRatio: null,
    builder: (sheetContext) => _LanguagePickerSheetContent(
      title: title,
      subtitle: subtitle,
      selectedLocale: selectedLocale,
      options: options,
      onSelected: (locale) {
        onSelected(locale);
        Navigator.of(sheetContext).pop();
      },
    ),
  );
}

class _LanguageOption {
  const new({required this.locale, required this.label, required this.icon});

  final Locale locale;
  final String label;
  final IconData icon;
}

class _LanguagePickerSheetContent extends StatelessWidget {
  const new({
    required this.title,
    required this.subtitle,
    required this.selectedLocale,
    required this.options,
    required this.onSelected,
  });

  final String title;
  final String subtitle;
  final Locale? selectedLocale;
  final List<_LanguageOption> options;
  final ValueChanged<Locale> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final topCorner = theme.style.borderRadius.lg.resolve(.ltr).topLeft;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: theme.colors.background,
        shape: RoundedSuperellipseBorder(
          side: BorderSide(
            color: theme.colors.border,
            width: theme.style.borderWidth,
          ),
          borderRadius: .vertical(top: topCorner),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const .fromLTRB(
            Spacing.lg,
            Spacing.md,
            Spacing.lg,
            Spacing.lg,
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            spacing: Spacing.lg,
            children: [
              Center(
                child: Container(
                  width: Spacing.xl + Spacing.md,
                  height: Spacing.xs2,
                  decoration: BoxDecoration(
                    color: theme.colors.border,
                    borderRadius: theme.style.borderRadius.pill,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: .start,
                spacing: Spacing.xs2,
                children: [
                  Text(
                    title,
                    style: theme.typography.display.md.copyWith(
                      color: theme.colors.foreground,
                      fontWeight: .w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: theme.typography.body.xs.copyWith(
                      color: theme.colors.mutedForeground,
                    ),
                  ),
                ],
              ),
              FTileGroup(
                children: [
                  for (final option in options)
                    FTile(
                      key: ValueKey(option.locale),
                      selected:
                          option.locale.languageCode ==
                          selectedLocale?.languageCode,
                      prefix: Icon(
                        option.icon,
                        size: theme.typography.body.md.fontSize,
                        color:
                            option.locale.languageCode ==
                                selectedLocale?.languageCode
                            ? theme.colors.primary
                            : theme.colors.mutedForeground,
                      ),
                      title: Text(
                        option.label,
                        style: theme.typography.body.sm.copyWith(
                          color: theme.colors.foreground,
                          fontWeight:
                              option.locale.languageCode ==
                                  selectedLocale?.languageCode
                              ? .w600
                              : .w500,
                        ),
                      ),
                      suffix: Builder(
                        builder: (context) {
                          if (option.locale.languageCode !=
                              selectedLocale?.languageCode) {
                            return const SizedBox.shrink();
                          }

                          return Icon(
                            FLucideIcons.check,
                            size: theme.typography.body.md.fontSize,
                            color: theme.colors.primary,
                          );
                        },
                      ),
                      onPress: () => onSelected(option.locale),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
