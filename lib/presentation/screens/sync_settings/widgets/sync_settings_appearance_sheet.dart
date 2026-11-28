import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';
import 'package:material_ui/material_ui.dart';

class _AppearanceOption {
  const new({required this.mode, required this.label, required this.icon});

  final ThemeMode mode;
  final String label;
  final IconData icon;
}

class SyncSettingsAppearanceSheet extends StatelessWidget {
  const new _(
    this._options, {
    required this.title,
    required this.selectedMode,
    required this.onSelected,
  });

  final String title;
  final ThemeMode selectedMode;
  final List<_AppearanceOption> _options;
  final ValueChanged<ThemeMode> onSelected;

  static Future<void> show({
    required BuildContext context,
    required ThemeMode selectedMode,
    required ValueChanged<ThemeMode> onSelected,
  }) {
    final appearanceTitle = context.translate(
      'syncSettings.preferences.appearanceTitle',
      fallback: 'App Theme',
    );
    final options = [
      _AppearanceOption(
        mode: .system,
        label: context.translate(
          'syncSettings.preferences.appearanceSystem',
          fallback: 'System',
        ),
        icon: FLucideIcons.monitorSmartphone,
      ),
      _AppearanceOption(
        mode: .light,
        label: context.translate(
          'syncSettings.preferences.appearanceLight',
          fallback: 'Light',
        ),
        icon: FLucideIcons.sun,
      ),
      _AppearanceOption(
        mode: .dark,
        label: context.translate(
          'syncSettings.preferences.appearanceDark',
          fallback: 'Dark',
        ),
        icon: FLucideIcons.moon,
      ),
    ];

    return showFSheet<void>(
      context: context,
      side: .btt,
      mainAxisMaxRatio: null,
      builder: (sheetContext) => SyncSettingsAppearanceSheet._(
        options,
        title: appearanceTitle,
        selectedMode: selectedMode,
        onSelected: (mode) {
          onSelected(mode);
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
              key: ValueKey(option.mode),
              selected: option.mode == selectedMode,
              prefix: Icon(
                option.icon,
                size: theme.typography.body.md.fontSize,
                color: option.mode == selectedMode
                    ? theme.colors.primary
                    : theme.colors.mutedForeground,
              ),
              title: Text(
                option.label,
                style: theme.typography.body.sm.copyWith(
                  color: theme.colors.foreground,
                  fontWeight: option.mode == selectedMode ? .w600 : .w500,
                ),
              ),
              suffix: Builder(
                builder: (context) {
                  if (option.mode != selectedMode) {
                    return const SizedBox.shrink();
                  }

                  return Icon(
                    FLucideIcons.check,
                    size: theme.typography.body.md.fontSize,
                    color: theme.colors.primary,
                  );
                },
              ),
              onPress: () => onSelected(option.mode),
            ),
        ],
      ),
    );
  }
}
