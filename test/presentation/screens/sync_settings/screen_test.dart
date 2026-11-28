import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/models/offline_bible_model.dart';
import 'package:logos/presentation/providers/sync_settings_provider.dart';
import 'package:logos/presentation/providers/theme_mode_provider.dart';
import 'package:logos/presentation/screens/sync_settings/screen.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_status_card.dart';
import 'package:logos/presentation/widgets/application.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SyncSettingsScreen', () {
    testWidgets('renders status card, preferences, and offline bibles', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: SyncSettingsScreen())),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sync & Settings'), findsOneWidget);
      expect(find.text('Up to Date'), findsOneWidget);
      expect(find.text('Local Server'), findsOneWidget);
      expect(find.text('Home server · VPN connected'), findsOneWidget);
      expect(find.text('Last synced today at 9:40 AM'), findsOneWidget);
      expect(find.text('Sync Now'), findsOneWidget);

      expect(find.text('Preferences'), findsOneWidget);
      expect(find.text('Auto-Sync Over VPN'), findsOneWidget);
      expect(find.text('Only sync on your private connection'), findsOneWidget);
      expect(find.text('App Theme'), findsOneWidget);
      expect(find.text('Gentle on your eyes in dim rooms'), findsOneWidget);

      expect(find.text('Offline Bibles'), findsOneWidget);
      expect(find.text('KJV'), findsOneWidget);
      expect(find.text('King James Version'), findsOneWidget);
      expect(find.text('4.2 MB · Downloaded'), findsOneWidget);
      expect(find.text('TB'), findsOneWidget);
      expect(find.text('Terjemahan Baru'), findsOneWidget);
      expect(find.text('5.1 MB · Downloaded'), findsOneWidget);
      expect(find.text('ESV'), findsOneWidget);
      expect(find.text('English Standard Version'), findsOneWidget);
      expect(find.text('7.8 MB · Downloaded'), findsOneWidget);
    });

    testWidgets('renders Indonesian translations when locale is id', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: Application(locale: Locale('id'), home: SyncSettingsScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sinkronisasi & Pengaturan'), findsOneWidget);
      expect(find.text('Terbaru'), findsOneWidget);
      expect(find.text('Server Lokal'), findsOneWidget);
      expect(find.text('Sinkronkan Sekarang'), findsOneWidget);
      expect(find.text('Preferensi'), findsOneWidget);
      expect(find.text('Sinkron Otomatis via VPN'), findsOneWidget);
      expect(find.text('Tema Aplikasi'), findsOneWidget);
      expect(find.text('Alkitab Luring'), findsOneWidget);
    });

    testWidgets('updates sync timestamp when Sync Now is pressed', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(child: Application(home: SyncSettingsScreen())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sync Now'));
      await tester.pumpAndSettle();

      expect(find.text('Last synced just now'), findsOneWidget);
    });

    testWidgets('toggles auto-sync over VPN via switch or row tap', (
      tester,
    ) async {
      final container = ProviderContainer.test();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const Application(home: SyncSettingsScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        container.read(syncSettingsControllerProvider).autoSyncOverVpn,
        isTrue,
      );

      await tester.tap(find.byType(FSwitch));
      await tester.pumpAndSettle();

      expect(
        container.read(syncSettingsControllerProvider).autoSyncOverVpn,
        isFalse,
      );

      await tester.tap(find.text('Auto-Sync Over VPN'));
      await tester.pumpAndSettle();

      expect(
        container.read(syncSettingsControllerProvider).autoSyncOverVpn,
        isTrue,
      );
    });

    testWidgets('changes App Theme theme mode via bottom sheet', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = .light;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      final container = ProviderContainer.test();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const Application(home: SyncSettingsScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(FTileGroup), findsOneWidget);
      expect(find.text('System'), findsOneWidget);
      expect(
        tester.widget<FTheme>(find.byType(FTheme)).data.colors.brightness,
        Brightness.light,
      );

      await tester.tap(find.text('App Theme'));
      await tester.pumpAndSettle();

      expect(find.byType(FTileGroup), findsNWidgets(2));
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);

      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      expect(find.byType(FTileGroup), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);
      expect(container.read(themeModeControllerProvider), ThemeMode.dark);
      expect(
        tester.widget<FTheme>(find.byType(FTheme)).data.colors.brightness,
        Brightness.dark,
      );

      await tester.tap(find.text('App Theme'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Light'));
      await tester.pumpAndSettle();

      expect(find.byType(FTileGroup), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(container.read(themeModeControllerProvider), ThemeMode.light);
      expect(
        tester.widget<FTheme>(find.byType(FTheme)).data.colors.brightness,
        Brightness.light,
      );
    });

    testWidgets('invokes onPressedBack when back action is tapped', (
      tester,
    ) async {
      var backPressed = false;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: SyncSettingsScreen(onPressedBack: () => backPressed = true),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();

      expect(backPressed, isTrue);
    });

    testWidgets('shows empty offline Bibles state and invokes row callback', (
      tester,
    ) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: Application(home: SyncSettingsScreen(offlineBibles: [])),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No offline Bibles available.'), findsOneWidget);

      OfflineBibleModel? tappedBible;
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: SyncSettingsScreen(
              onPressedBible: ({required bible}) => tappedBible = bible,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('King James Version'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('King James Version'));
      await tester.pumpAndSettle();

      expect(tappedBible?.code, 'KJV');
    });

    testWidgets('renders without overflow on narrow viewport and large text', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(1.6)),
          child: ProviderScope(
            child: Application(
              locale: Locale('id'),
              home: SyncSettingsScreen(
                offlineBibles: [
                  OfflineBibleModel(
                    code: 'VERYLONGTRANSLATIONCODE',
                    name: 'Terjemahan Bahasa Indonesia Sehari-hari',
                    sizeLabel: '12.4 MB',
                    isDownloaded: false,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('12.4 MB · Belum diunduh'), findsOneWidget);

      await tester.ensureVisible(find.text('Tema Aplikasi'));
      await tester.tap(find.text('Tema Aplikasi'));
      await tester.pumpAndSettle();

      expect(find.byType(FTileGroup), findsNWidgets(2));
      expect(find.text('Gelap'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders cleanly in dark mode on 375px screen', (tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 667));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const ProviderScope(
          child: Application(themeMode: .dark, home: SyncSettingsScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sync & Settings'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders offline and syncing states without raw i18n keys', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            locale: const Locale('id'),
            home: FScaffold(
              child: Column(
                spacing: 16,
                children: [
                  SyncSettingsStatusCard(
                    isSynced: false,
                    isSyncing: false,
                    hasSyncedManually: false,
                    onPressedSyncNow: () {},
                  ),
                  SyncSettingsStatusCard(
                    isSynced: true,
                    isSyncing: true,
                    hasSyncedManually: true,
                    onPressedSyncNow: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Luring'), findsOneWidget);
      expect(find.text('Server rumah · Luring'), findsOneWidget);
      expect(find.text('Menyinkronkan...'), findsNWidgets(2));
      expect(find.text('Baru saja disinkronkan'), findsOneWidget);

      final allTexts = tester
          .widgetList<Text>(find.byType(Text))
          .map((widget) => widget.data ?? '')
          .toList();
      expect(
        allTexts.where((text) => text.startsWith('syncSettings.')),
        isEmpty,
      );
    });
  });
}
