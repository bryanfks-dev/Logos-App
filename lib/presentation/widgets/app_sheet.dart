import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/theme/spacing.dart';

class AppSheet extends StatelessWidget {
  const new({
    required this.title,
    required this.child,
    this.onPressedClose,
    super.key,
  });

  final String title;
  final Widget child;
  final VoidCallback? onPressedClose;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final topCorner = theme.style.borderRadius.lg.resolve(.ltr).topLeft;

    void handleOnPressedClose() {
      if (onPressedClose != null) {
        onPressedClose?.call();
        return;
      }

      Navigator.of(context).pop();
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
          padding: const .all(Spacing.lg),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            spacing: Spacing.lg,
            children: [
              Row(
                spacing: Spacing.sm,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: theme.typography.display.md.copyWith(
                        color: theme.colors.foreground,
                        fontWeight: .w700,
                      ),
                    ),
                  ),
                  FButton.icon(
                    variant: .ghost,
                    onPress: handleOnPressedClose,
                    semanticsLabel: context.translate(
                      'common.close',
                      fallback: 'Close',
                    ),
                    child: Icon(
                      FLucideIcons.x,
                      size: theme.typography.body.lg.fontSize,
                      color: theme.colors.mutedForeground,
                    ),
                  ),
                ],
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
