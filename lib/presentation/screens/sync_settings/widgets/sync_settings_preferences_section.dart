import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/server_config.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_appearance_sheet.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_language_picker_sheet.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_section_header.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_server_credentials_sheet.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

class SyncSettingsPreferencesSection extends StatelessWidget {
  const new({
    required this.autoSyncOverVpn,
    required this.onChangedAutoSyncOverVpn,
    required this.themeMode,
    required this.onChangedThemeMode,
    required this.selectedLocale,
    required this.onChangedLocale,
    required this.serverConfig,
    required this.onSavedServerConfig,
    super.key,
  });

  final bool autoSyncOverVpn;
  final ValueChanged<bool> onChangedAutoSyncOverVpn;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onChangedThemeMode;
  final Locale? selectedLocale;
  final ValueChanged<Locale> onChangedLocale;
  final ServerConfig? serverConfig;
  final void Function({
    required String host,
    required int port,
    required String token,
  })
  onSavedServerConfig;

  String _resolveLanguageLabel(BuildContext context) {
    final code = selectedLocale?.languageCode;
    if (code == 'id') {
      return context.translate(
        'syncSettings.preferences.languageIndonesian',
        fallback: 'Bahasa Indonesia',
      );
    }

    return context.translate(
      'syncSettings.preferences.languageEnglish',
      fallback: 'English',
    );
  }

  String _resolveServerStatusLabel(BuildContext context) {
    if (serverConfig?.isValid ?? false) {
      return context.translate(
        'syncSettings.preferences.serverConfigured',
        fallback: 'Configured',
      );
    }

    return context.translate(
      'syncSettings.preferences.serverNotConfigured',
      fallback: 'Not Configured',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final sectionTitle = context.translate(
      'syncSettings.preferences.sectionTitle',
      fallback: 'Preferences',
    );
    final autoSyncTitle = context.translate(
      'syncSettings.preferences.autoSyncTitle',
      fallback: 'Auto-Sync Over VPN',
    );
    final autoSyncSubtitle = context.translate(
      'syncSettings.preferences.autoSyncSubtitle',
      fallback: 'Only sync on your private connection',
    );
    final appearanceTitle = context.translate(
      'syncSettings.preferences.appearanceTitle',
      fallback: 'App Theme',
    );
    final appearanceSubtitle = context.translate(
      'syncSettings.preferences.appearanceSubtitle',
      fallback: 'Gentle on your eyes in dim rooms',
    );
    final systemLabel = context.translate(
      'syncSettings.preferences.appearanceSystem',
      fallback: 'System',
    );
    final lightLabel = context.translate(
      'syncSettings.preferences.appearanceLight',
      fallback: 'Light',
    );
    final darkLabel = context.translate(
      'syncSettings.preferences.appearanceDark',
      fallback: 'Dark',
    );
    final languageTitle = context.translate(
      'syncSettings.preferences.languageTitle',
      fallback: 'Language',
    );
    final languageSubtitle = context.translate(
      'syncSettings.preferences.languageSubtitle',
      fallback: 'Select app language',
    );
    final serverTitle = context.translate(
      'syncSettings.preferences.serverTitle',
      fallback: 'Server Connection',
    );
    final serverSubtitle = context.translate(
      'syncSettings.preferences.serverSubtitle',
      fallback: 'Configure your sync server',
    );
    final selectedModeLabel = switch (themeMode) {
      .system => systemLabel,
      .light => lightLabel,
      .dark => darkLabel,
    };
    final selectedLanguageLabel = _resolveLanguageLabel(context);
    final serverStatusLabel = _resolveServerStatusLabel(context);
    final isServerConfigValid = serverConfig?.isValid ?? false;

    void handleOnPressedAutoSyncRow() {
      if (!isServerConfigValid) {
        return;
      }

      onChangedAutoSyncOverVpn(!autoSyncOverVpn);
    }

    Future<void> handleOnPressedAppearance() =>
        SyncSettingsAppearanceSheet.show(
          context: context,
          selectedMode: themeMode,
          onSelected: onChangedThemeMode,
        );

    Future<void> handleOnPressedLanguage() =>
        SyncSettingsLanguagePickerSheet.show(
          context: context,
          selectedLocale: selectedLocale,
          onSelected: onChangedLocale,
        );

    Future<void> handleOnPressedServer() =>
        SyncSettingsServerCredentialsSheet.show(
          context: context,
          currentConfig: serverConfig,
          onSaved: onSavedServerConfig,
        );

    return Column(
      crossAxisAlignment: .start,
      spacing: Spacing.sm,
      children: [
        SyncSettingsSectionHeader(title: sectionTitle),
        FTileGroup(
          physics: const NeverScrollableScrollPhysics(),
          style: .delta(
            decoration: .shapeDelta(
              shape: RoundedSuperellipseBorder(
                side: BorderSide(
                  color: theme.colors.border,
                  width: theme.style.borderWidth,
                ),
                borderRadius: theme.style.borderRadius.lg,
              ),
              color: theme.colors.card,
            ),
          ),
          children: [
            FTile(
              enabled: isServerConfigValid,
              prefix: Icon(
                FLucideIcons.shieldCheck,
                size: theme.typography.body.md.fontSize,
                color: isServerConfigValid
                    ? theme.colors.mutedForeground
                    : theme.colors.disable(theme.colors.mutedForeground),
              ),
              title: Text(
                autoSyncTitle,
                style: theme.typography.body.xs.copyWith(
                  color: isServerConfigValid
                      ? theme.colors.foreground
                      : theme.colors.disable(theme.colors.foreground),
                  fontWeight: .w600,
                ),
              ),
              subtitle: Text(
                autoSyncSubtitle,
                style: theme.typography.body.xs2.copyWith(
                  color: isServerConfigValid
                      ? theme.colors.mutedForeground
                      : theme.colors.disable(theme.colors.mutedForeground),
                ),
              ),
              suffix: FSwitch(
                enabled: isServerConfigValid,
                value: autoSyncOverVpn,
                onChange: isServerConfigValid ? onChangedAutoSyncOverVpn : null,
                semanticsLabel: autoSyncTitle,
              ),
              onPress: isServerConfigValid ? handleOnPressedAutoSyncRow : null,
            ),
            FTile(
              prefix: Icon(
                FLucideIcons.palette,
                size: theme.typography.body.md.fontSize,
                color: theme.colors.mutedForeground,
              ),
              title: Text(
                appearanceTitle,
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.foreground,
                  fontWeight: .w600,
                ),
              ),
              subtitle: Text(
                appearanceSubtitle,
                style: theme.typography.body.xs2.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
              details: Text(
                selectedModeLabel,
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
              suffix: Icon(
                FLucideIcons.chevronRight,
                size: theme.typography.body.md.fontSize,
                color: theme.colors.mutedForeground,
              ),
              semanticsLabel: '$appearanceTitle, $selectedModeLabel',
              onPress: handleOnPressedAppearance,
            ),
            FTile(
              prefix: Icon(
                FLucideIcons.languages,
                size: theme.typography.body.md.fontSize,
                color: theme.colors.mutedForeground,
              ),
              title: Text(
                languageTitle,
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.foreground,
                  fontWeight: .w600,
                ),
              ),
              subtitle: Text(
                languageSubtitle,
                style: theme.typography.body.xs2.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
              details: Text(
                selectedLanguageLabel,
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
              suffix: Icon(
                FLucideIcons.chevronRight,
                size: theme.typography.body.md.fontSize,
                color: theme.colors.mutedForeground,
              ),
              semanticsLabel: '$languageTitle, $selectedLanguageLabel',
              onPress: handleOnPressedLanguage,
            ),
            FTile(
              prefix: Icon(
                FLucideIcons.server,
                size: theme.typography.body.md.fontSize,
                color: theme.colors.mutedForeground,
              ),
              title: Text(
                serverTitle,
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.foreground,
                  fontWeight: .w600,
                ),
              ),
              subtitle: Text(
                serverSubtitle,
                style: theme.typography.body.xs2.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
              details: Text(
                serverStatusLabel,
                style: theme.typography.body.xs.copyWith(
                  color: theme.colors.mutedForeground,
                ),
              ),
              suffix: Icon(
                FLucideIcons.chevronRight,
                size: theme.typography.body.md.fontSize,
                color: theme.colors.mutedForeground,
              ),
              semanticsLabel: '$serverTitle, $serverStatusLabel',
              onPress: handleOnPressedServer,
            ),
          ],
        ),
      ],
    );
  }
}
