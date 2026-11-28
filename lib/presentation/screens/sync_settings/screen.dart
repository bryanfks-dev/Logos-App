import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/constants/sync_settings_defaults.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/offline_bible_model.dart';
import 'package:logos/presentation/providers/locale_provider.dart';
import 'package:logos/presentation/providers/server_config_provider.dart';
import 'package:logos/presentation/providers/sync_settings_provider.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_offline_bibles_section.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_preferences_section.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_status_card.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

class SyncSettingsScreen extends ConsumerWidget {
  const new({
    this.offlineBibles = kDefaultOfflineBibles,
    this.onPressedBack,
    this.onPressedSyncNow,
    this.onPressedBible,
    super.key,
  });

  final List<OfflineBibleModel> offlineBibles;
  final VoidCallback? onPressedBack;
  final VoidCallback? onPressedSyncNow;
  final void Function({required OfflineBibleModel bible})? onPressedBible;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final themeMode = ref.watch(themeModeControllerProvider);
    final syncState = ref.watch(syncSettingsControllerProvider);
    final selectedLocale = ref.watch(localeControllerProvider);
    final serverConfig = ref.watch(serverConfigControllerProvider);
    final isServerConfigValid = serverConfig?.isValid ?? false;

    void handleOnPressedBack() {
      if (onPressedBack != null) {
        onPressedBack?.call();
        return;
      }

      Navigator.of(context).maybePop();
    }

    void handleOnPressedSyncNow() {
      if (!isServerConfigValid) {
        return;
      }

      if (onPressedSyncNow != null) {
        onPressedSyncNow?.call();
        return;
      }

      ref.read(syncSettingsControllerProvider.notifier).syncNow();
    }

    void handleOnChangedAutoSyncOverVpn({required bool enabled}) {
      if (!isServerConfigValid) {
        return;
      }

      ref.read(syncSettingsControllerProvider.notifier).autoSyncOverVpn =
          enabled;
    }

    void handleOnChangedThemeMode(ThemeMode mode) {
      ref.read(themeModeControllerProvider.notifier).themeMode = mode;
    }

    void handleOnChangedLocale(Locale locale) {
      ref.read(localeControllerProvider.notifier).locale = locale;
    }

    void handleOnSavedServerConfig({
      required String host,
      required int port,
      required String token,
    }) {
      ref
          .read(serverConfigControllerProvider.notifier)
          .update(host: host, port: port, token: token);
    }

    return FScaffold(
      header: FHeader.nested(
        titleAlignment: .centerLeft,
        style: .delta(
          actionStyle: .delta(
            iconStyle: .delta([
              .all(.delta(size: theme.typography.body.md.fontSize)),
            ]),
          ),
        ),
        prefixes: [
          FHeaderAction.back(
            onPress: handleOnPressedBack,
            semanticsLabel: context.translate(
              'syncSettings.header.back',
              fallback: 'Back',
            ),
          ),
        ],
        title: Text(
          context.translate(
            'syncSettings.header.title',
            fallback: 'Sync & Settings',
          ),
          style: theme.typography.display.xl.copyWith(
            color: theme.colors.foreground,
            fontWeight: .w700,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const .only(top: Spacing.xs, bottom: Spacing.xl),
          child: Column(
            crossAxisAlignment: .start,
            spacing: Spacing.lg,
            children: [
              SyncSettingsStatusCard(
                isSynced: syncState.isSynced,
                isSyncing: syncState.isSyncing,
                hasSyncedManually: syncState.hasSyncedManually,
                isServerConfigValid: isServerConfigValid,
                onPressedSyncNow: handleOnPressedSyncNow,
              ),
              SyncSettingsPreferencesSection(
                autoSyncOverVpn: syncState.autoSyncOverVpn,
                onChangedAutoSyncOverVpn: (enabled) =>
                    handleOnChangedAutoSyncOverVpn(enabled: enabled),
                themeMode: themeMode,
                onChangedThemeMode: handleOnChangedThemeMode,
                selectedLocale: selectedLocale,
                onChangedLocale: handleOnChangedLocale,
                serverConfig: serverConfig,
                onSavedServerConfig: handleOnSavedServerConfig,
              ),
              SyncSettingsOfflineBiblesSection(
                bibles: offlineBibles,
                onPressedBible: onPressedBible,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
