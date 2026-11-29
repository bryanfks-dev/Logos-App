import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:logos/presentation/screens/sync_settings/widgets/sync_settings_server_credentials_sheet.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/widgets/application.dart';

void main() {
  group('SyncSettingsServerCredentialsSheet', () {
    testWidgets('maintains Spacing.xl gap between inputs and submit button', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: Application(
            home: SyncSettingsServerCredentialsSheet(
              title: 'Configure Server Credentials',
              hostLabel: 'IP / Host',
              portLabel: 'Port',
              tokenLabel: 'Token',
              saveLabel: 'Save',
              currentConfig: null,
              onSaved: ({required host, required port, required token}) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final tokenFieldRect = tester.getRect(find.byType(FTextField).last);
      final submitButtonRect = tester.getRect(
        find.widgetWithText(FButton, 'Save'),
      );

      expect(submitButtonRect.top - tokenFieldRect.bottom, Spacing.xl);
    });
  });
}
