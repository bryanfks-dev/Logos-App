import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_status_card.dart';
import 'package:logos/presentation/widgets/application.dart';

void main() {
  group('SyncSettingsStatusCard', () {
    testWidgets('renders synced state with badge, cloudCheck, and clock icon', (
      tester,
    ) async {
      var pressed = false;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: FScaffold(
              child: SyncSettingsStatusCard(
                isSynced: true,
                isSyncing: false,
                hasSyncedManually: false,
                isServerConfigValid: true,
                onPressedSyncNow: () {
                  pressed = true;
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Up to Date'), findsOneWidget);
      expect(find.text('Home server · Connected'), findsOneWidget);
      expect(find.text('Last synced today at 9:40 AM'), findsOneWidget);
      expect(find.text('Sync Now'), findsOneWidget);
      expect(find.byIcon(FLucideIcons.cloudCheck), findsOneWidget);
      expect(find.byIcon(FLucideIcons.clock4), findsOneWidget);

      await tester.tap(find.text('Sync Now'));
      await tester.pumpAndSettle();
      expect(pressed, isTrue);
    });

    testWidgets('renders offline state with cloudOff icon', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: FScaffold(
              child: SyncSettingsStatusCard(
                isSynced: false,
                isSyncing: false,
                hasSyncedManually: false,
                isServerConfigValid: true,
                onPressedSyncNow: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Offline'), findsOneWidget);
      expect(find.text('Home server · Offline'), findsOneWidget);
      expect(find.byIcon(FLucideIcons.cloudOff), findsOneWidget);
    });

    testWidgets('renders syncing state and disables Sync Now button', (
      tester,
    ) async {
      var pressed = false;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: FScaffold(
              child: SyncSettingsStatusCard(
                isSynced: false,
                isSyncing: true,
                hasSyncedManually: true,
                isServerConfigValid: true,
                onPressedSyncNow: () {
                  pressed = true;
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Syncing...'), findsNWidgets(2));
      expect(find.text('Last synced just now'), findsOneWidget);
      expect(find.byIcon(FLucideIcons.refreshCw), findsNWidgets(2));

      await tester.tap(find.byType(FButton));
      await tester.pumpAndSettle();
      expect(pressed, isFalse);
    });

    testWidgets('disables Sync Now when server config is invalid', (
      tester,
    ) async {
      var pressed = false;

      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: FScaffold(
              child: SyncSettingsStatusCard(
                isSynced: true,
                isSyncing: false,
                hasSyncedManually: false,
                isServerConfigValid: false,
                onPressedSyncNow: () {
                  pressed = true;
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sync Now'));
      await tester.pumpAndSettle();
      expect(pressed, isFalse);
    });
  });
}
