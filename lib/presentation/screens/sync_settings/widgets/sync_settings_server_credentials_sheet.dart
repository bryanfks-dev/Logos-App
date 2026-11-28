import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/server_config.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showServerCredentialsSheet({
  required BuildContext context,
  required ServerConfig? currentConfig,
  required void Function({
    required String host,
    required int port,
    required String token,
  })
  onSaved,
}) {
  final sheetTitle = context.translate(
    'syncSettings.preferences.serverSheetTitle',
    fallback: 'Server Credentials',
  );
  final sheetSubtitle = context.translate(
    'syncSettings.preferences.serverSheetSubtitle',
    fallback: 'Enter your server connection details',
  );
  final hostLabel = context.translate(
    'syncSettings.preferences.serverHost',
    fallback: 'IP / Host',
  );
  final portLabel = context.translate(
    'syncSettings.preferences.serverPort',
    fallback: 'Port',
  );
  final tokenLabel = context.translate(
    'syncSettings.preferences.serverToken',
    fallback: 'Token',
  );
  final saveLabel = context.translate(
    'syncSettings.preferences.serverSave',
    fallback: 'Save',
  );

  return showFSheet<void>(
    context: context,
    side: .btt,
    mainAxisMaxRatio: null,
    builder: (sheetContext) => _ServerCredentialsSheetContent(
      title: sheetTitle,
      subtitle: sheetSubtitle,
      hostLabel: hostLabel,
      portLabel: portLabel,
      tokenLabel: tokenLabel,
      saveLabel: saveLabel,
      currentConfig: currentConfig,
      onSaved: ({required host, required port, required token}) {
        onSaved(host: host, port: port, token: token);
        Navigator.of(sheetContext).pop();
      },
    ),
  );
}

class _ServerCredentialsSheetContent extends HookWidget {
  const new({
    required this.title,
    required this.subtitle,
    required this.hostLabel,
    required this.portLabel,
    required this.tokenLabel,
    required this.saveLabel,
    required this.currentConfig,
    required this.onSaved,
  });

  final String title;
  final String subtitle;
  final String hostLabel;
  final String portLabel;
  final String tokenLabel;
  final String saveLabel;
  final ServerConfig? currentConfig;
  final void Function({
    required String host,
    required int port,
    required String token,
  })
  onSaved;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final topCorner = theme.style.borderRadius.lg.resolve(.ltr).topLeft;

    final hostController = useTextEditingController(
      text: currentConfig?.host ?? '',
    );
    final portController = useTextEditingController(
      text: currentConfig != null && currentConfig!.port > 0
          ? currentConfig!.port.toString()
          : '',
    );
    final tokenController = useTextEditingController(
      text: currentConfig?.token ?? '',
    );

    void handleOnPressedSave() {
      final host = hostController.text.trim();
      final port = int.tryParse(portController.text.trim()) ?? 0;
      final token = tokenController.text.trim();

      if (host.isEmpty) {
        return;
      }

      onSaved(host: host, port: port, token: token);
    }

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
              Column(
                spacing: Spacing.md,
                children: [
                  FTextField(
                    control: .managed(controller: hostController),
                    label: Text(hostLabel),
                    hint: '192.168.1.100',
                    keyboardType: .url,
                    textInputAction: .next,
                  ),
                  FTextField(
                    control: .managed(controller: portController),
                    label: Text(portLabel),
                    hint: '8080',
                    keyboardType: .number,
                    textInputAction: .next,
                  ),
                  FTextField(
                    control: .managed(controller: tokenController),
                    label: Text(tokenLabel),
                    hint: 'your-auth-token',
                    obscureText: true,
                    textInputAction: .done,
                  ),
                ],
              ),
              SizedBox(
                width: double.infinity,
                child: FButton(
                  onPress: handleOnPressedSave,
                  child: Text(saveLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
