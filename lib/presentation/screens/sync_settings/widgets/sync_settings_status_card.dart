import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';

class SyncSettingsStatusCard extends StatelessWidget {
  const new({
    required this.isSynced,
    required this.isSyncing,
    required this.hasSyncedManually,
    required this.isServerConfigValid,
    required this.onPressedSyncNow,
    super.key,
  });

  final bool isSynced;
  final bool isSyncing;
  final bool hasSyncedManually;
  final bool isServerConfigValid;
  final VoidCallback onPressedSyncNow;

  Color _resolveStatusColor(FThemeData theme) {
    if (isSyncing) {
      return theme.colors.primary;
    }

    if (isSynced) {
      return theme.colors.app.success;
    }

    return theme.colors.destructive;
  }

  IconData _resolveStatusIcon() {
    if (isSyncing) {
      return FLucideIcons.refreshCw;
    }

    if (isSynced) {
      return FLucideIcons.cloudCheck;
    }

    return FLucideIcons.cloudOff;
  }

  String _resolveStatusLabel(BuildContext context) {
    if (isSyncing) {
      return context.translate(
        'syncSettings.status.syncing',
        fallback: 'Syncing...',
      );
    }

    if (isSynced) {
      return context.translate(
        'syncSettings.status.upToDate',
        fallback: 'Up to Date',
      );
    }

    return context.translate(
      'syncSettings.status.offline',
      fallback: 'Offline',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final statusLabel = _resolveStatusLabel(context);
    final statusColor = _resolveStatusColor(theme);
    final connectionLabel = context.translate(
      isSynced
          ? 'syncSettings.status.connection'
          : 'syncSettings.status.connectionOffline',
      fallback: isSynced ? 'Home server · Connected' : 'Home server · Offline',
    );
    final lastSyncedLabel = context.translate(
      hasSyncedManually
          ? 'syncSettings.status.lastSyncedJustNow'
          : 'syncSettings.status.lastSynced',
      fallback: hasSyncedManually
          ? 'Last synced just now'
          : 'Last synced today at 9:40 AM',
    );
    final syncButtonLabel = context.translate(
      isSyncing ? 'syncSettings.status.syncing' : 'syncSettings.status.syncNow',
      fallback: isSyncing ? 'Syncing...' : 'Sync Now',
    );
    final isSyncDisabled = isSyncing || !isServerConfigValid;
    final buttonForeground = isSyncDisabled
        ? theme.colors.disable(theme.colors.primaryForeground)
        : theme.colors.primaryForeground;

    return FCard(
      builder: (context, style, child) =>
          Padding(padding: style.padding, child: child),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            spacing: Spacing.md,
            children: [
              Icon(
                _resolveStatusIcon(),
                size: theme.typography.display.lg.fontSize,
                color: statusColor,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: Spacing.xs3,
                  children: [
                    Text(
                      statusLabel,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: theme.typography.display.sm.copyWith(
                        color: statusColor,
                        fontWeight: .w600,
                      ),
                    ),
                    Text(
                      connectionLabel,
                      style: theme.typography.body.xs2.copyWith(
                        color: theme.colors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const FDivider(
            style: .delta(padding: .value(.symmetric(vertical: Spacing.md))),
          ),
          Column(
            crossAxisAlignment: .start,
            spacing: Spacing.sm,
            children: [
              Row(
                spacing: Spacing.xs,
                children: [
                  Icon(
                    FLucideIcons.clock4,
                    size: theme.typography.body.xs2.fontSize,
                    color: theme.colors.mutedForeground,
                  ),
                  Expanded(
                    child: Text(
                      lastSyncedLabel,
                      style: theme.typography.body.xs2.copyWith(
                        color: theme.colors.mutedForeground,
                      ),
                    ),
                  ),
                ],
              ),
              FButton(
                prefix: Icon(FLucideIcons.refreshCw, color: buttonForeground),
                onPress: isSyncDisabled ? null : onPressedSyncNow,
                child: Flexible(
                  child: Text(
                    syncButtonLabel,
                    textAlign: .center,
                    style: theme.typography.body.sm.copyWith(
                      color: buttonForeground,
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
