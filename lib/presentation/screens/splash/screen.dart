import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/constants/splash_defaults.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
import 'package:logos/presentation/theme/spacing.dart';
import 'package:logos/presentation/theme/theme.dart';

class SplashScreen extends HookWidget {
  const new({this.duration = kSplashDuration, this.onCompleted, super.key});

  final Duration duration;
  final VoidCallback? onCompleted;

  void _navigateToLibrary(BuildContext context) {
    if (!context.mounted) {
      return;
    }

    if (onCompleted != null) {
      onCompleted?.call();
      return;
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const NotesLibraryScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final controller = useAnimationController(duration: duration);

    final entranceAnimation = useMemoized(
      () => CurvedAnimation(
        parent: controller,
        curve: const Interval(
          0,
          kSplashEntranceEndInterval,
          curve: Curves.easeOutCubic,
        ),
      ),
      [controller],
    );

    final scaleAnimation = useMemoized(
      () => Tween<double>(
        begin: kSplashInitialScale,
        end: 1,
      ).animate(entranceAnimation),
      [entranceAnimation],
    );

    useEffect(() {
      var isDisposed = false;

      unawaited(
        controller.forward().whenComplete(() {
          if (isDisposed) {
            return;
          }
          _navigateToLibrary(context);
        }),
      );

      return () {
        isDisposed = true;
      };
    }, [controller]);

    final title = context.translate('app.title', fallback: 'Logos');
    final subtitle = context.translate(
      'splash.subtitle',
      fallback: 'Sermon Notes & Scripture',
    );

    return FScaffold(
      childPad: false,
      child: SafeArea(
        child: Padding(
          padding: theme.style.pagePadding,
          child: Column(
            children: [
              const Spacer(),
              FadeTransition(
                opacity: entranceAnimation,
                child: ScaleTransition(
                  scale: scaleAnimation,
                  child: Column(
                    mainAxisSize: .min,
                    spacing: Spacing.lg,
                    children: [
                      DecoratedBox(
                        decoration: ShapeDecoration(
                          color: theme.colors.primary,
                          shape: RoundedSuperellipseBorder(
                            borderRadius: theme.style.borderRadius.lg,
                          ),
                          shadows: theme.style.floatingShadow,
                        ),
                        child: Padding(
                          padding: const .all(Spacing.xl),
                          child: Icon(
                            FLucideIcons.bookOpen,
                            size: theme.typography.display.xl4.fontSize,
                            color: theme.colors.primaryForeground,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: .min,
                        spacing: Spacing.xs2,
                        children: [
                          Text(
                            title,
                            textAlign: .center,
                            style: theme.typography.display.xl3.copyWith(
                              color: theme.colors.foreground,
                              fontWeight: .w700,
                            ),
                          ),
                          Text(
                            subtitle,
                            textAlign: .center,
                            style: theme.typography.body.md.copyWith(
                              color: theme.colors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const .only(bottom: Spacing.xl),
                child: FCircularProgress.loader(
                  style: .delta(iconStyle: .delta(color: theme.colors.primary)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
