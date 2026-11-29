import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/core/models/server_config.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/widgets/app_sheet.dart';
import 'package:material_ui/material_ui.dart';

class SyncSettingsServerCredentialsSheet extends HookWidget {
  const new({
    required this.title,
    required this.hostLabel,
    required this.portLabel,
    required this.tokenLabel,
    required this.saveLabel,
    required this.currentConfig,
    required this.onSaved,
    super.key,
  });

  final String title;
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

  static Future<void> show({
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
      builder: (sheetContext) => SyncSettingsServerCredentialsSheet(
        title: sheetTitle,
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

  @override
  Widget build(BuildContext context) {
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

    return AppSheet(
      title: title,
      child: Column(
        children: [
          Column(
            spacing: Spacing.md,
            children: [
              Row(
                crossAxisAlignment: .start,
                spacing: Spacing.md,
                children: [
                  Expanded(
                    flex: 2,
                    child: FTextField(
                      control: .managed(controller: hostController),
                      label: Text(hostLabel),
                      hint: '192.168.1.100',
                      keyboardType: .url,
                      textInputAction: .next,
                    ),
                  ),
                  Expanded(
                    child: FTextField(
                      control: .managed(controller: portController),
                      label: Text(portLabel),
                      hint: '8080',
                      keyboardType: .number,
                      textInputAction: .next,
                    ),
                  ),
                ],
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
          const SizedBox(height: Spacing.xl),
          SizedBox(
            width: double.infinity,
            child: FButton(
              size: .lg,
              onPress: handleOnPressedSave,
              child: Text(saveLabel),
            ),
          ),
        ],
      ),
    );
  }
}
