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
      fallback: isSynced
          ? 'Home server · VPN connected'
          : 'Home server · Offline',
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
              _StatusIconBox(isSynced: isSynced, isSyncing: isSyncing),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: Spacing.xs3,
                  children: [
                    Row(
                      spacing: Spacing.xs,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            shape: .circle,
                            color: statusColor,
                          ),
                          child: const SizedBox.square(dimension: Spacing.xs),
                        ),
                        Flexible(
                          child: Text(
                            statusLabel,
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: theme.typography.display.sm.copyWith(
                              color: theme.colors.foreground,
                              fontWeight: .w600,
                            ),
                          ),
                        ),
                      ],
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
              Text(
                lastSyncedLabel,
                style: theme.typography.body.xs2.copyWith(
                  color: theme.colors.mutedForeground,
                ),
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

class _StatusIconBox extends StatelessWidget {
  const new({required this.isSynced, required this.isSyncing});

  final bool isSynced;
  final bool isSyncing;

  IconData _resolveIcon() {
    if (isSyncing) {
      return FLucideIcons.refreshCw;
    }

    if (isSynced) {
      return FLucideIcons.wifi;
    }

    return FLucideIcons.cloudOff;
  }

  Color _resolveIconColor(FThemeData theme) {
    if (isSyncing || isSynced) {
      return theme.colors.primary;
    }

    return theme.colors.destructive;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return SizedBox.square(
      dimension: Spacing.xl + Spacing.lg,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          shape: RoundedSuperellipseBorder(
            side: BorderSide(
              color: theme.colors.border,
              width: theme.style.borderWidth,
            ),
            borderRadius: theme.style.borderRadius.md,
          ),
          color: isSyncing || isSynced
              ? theme.colors.secondary
              : theme.colors.muted,
        ),
        child: Center(
          child: Icon(
            _resolveIcon(),
            size: theme.typography.body.md.fontSize,
            color: _resolveIconColor(theme),
          ),
        ),
      ),
    );
  }
}
