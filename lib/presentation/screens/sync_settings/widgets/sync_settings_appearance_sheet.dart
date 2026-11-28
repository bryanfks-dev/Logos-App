import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showAppearanceThemeSheet({
  required BuildContext context,
  required ThemeMode selectedMode,
  required ValueChanged<ThemeMode> onSelected,
}) {
  final appearanceTitle = context.translate(
    'syncSettings.preferences.appearanceTitle',
    fallback: 'App Theme',
  );
  final appearanceSubtitle = context.translate(
    'syncSettings.preferences.appearanceSubtitle',
    fallback: 'Gentle on your eyes in dim rooms',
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
    builder: (sheetContext) => _AppearanceThemeSheetContent(
      title: appearanceTitle,
      subtitle: appearanceSubtitle,
      selectedMode: selectedMode,
      options: options,
      onSelected: (mode) {
        onSelected(mode);
        Navigator.of(sheetContext).pop();
      },
    ),
  );
}

class _AppearanceOption {
  const new({required this.mode, required this.label, required this.icon});

  final ThemeMode mode;
  final String label;
  final IconData icon;
}

class _AppearanceThemeSheetContent extends StatelessWidget {
  const new({
    required this.title,
    required this.subtitle,
    required this.selectedMode,
    required this.options,
    required this.onSelected,
  });

  final String title;
  final String subtitle;
  final ThemeMode selectedMode;
  final List<_AppearanceOption> options;
  final ValueChanged<ThemeMode> onSelected;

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
                          fontWeight: option.mode == selectedMode
                              ? .w600
                              : .w500,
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
            ],
          ),
        ),
      ),
    );
  }
}
