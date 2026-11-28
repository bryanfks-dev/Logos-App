import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';
import 'package:material_ui/material_ui.dart';

class _LanguageOption {
  const new({required this.locale, required this.label, required this.icon});

  final Locale locale;
  final String label;
  final IconData icon;
}

class SyncSettingsLanguagePickerSheet extends StatelessWidget {
  const new _(
    this._options, {
    required this.title,
    required this.selectedLocale,
    required this.onSelected,
  });

  final String title;
  final Locale? selectedLocale;
  final List<_LanguageOption> _options;
  final ValueChanged<Locale> onSelected;

  static Future<void> show({
    required BuildContext context,
    required Locale? selectedLocale,
    required ValueChanged<Locale> onSelected,
  }) {
    final title = context.translate(
      'syncSettings.preferences.languageTitle',
      fallback: 'Language',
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
      builder: (sheetContext) => SyncSettingsLanguagePickerSheet._(
        options,
        title: title,
        selectedLocale: selectedLocale,
        onSelected: (locale) {
          onSelected(locale);
          Navigator.of(sheetContext).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return AppSheet(
      title: title,
      child: FTileGroup(
        children: [
          for (final option in _options)
            FTile(
              key: ValueKey(option.locale),
              selected:
                  option.locale.languageCode == selectedLocale?.languageCode,
              prefix: Icon(
                option.icon,
                size: theme.typography.body.md.fontSize,
                color:
                    option.locale.languageCode == selectedLocale?.languageCode
                    ? theme.colors.primary
                    : theme.colors.mutedForeground,
              ),
              title: Text(
                option.label,
                style: theme.typography.body.sm.copyWith(
                  color: theme.colors.foreground,
                  fontWeight:
                      option.locale.languageCode == selectedLocale?.languageCode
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
    );
  }
}
