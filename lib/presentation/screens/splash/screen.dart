import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:forui/forui.dart';
import 'package:logos/core/constants/splash_defaults.dart';
import 'package:logos/core/extensions/localization_extension.dart';
import 'package:logos/presentation/screens/notes_library/screen.dart';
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

    return FScaffold(
      childPad: false,
      scaffoldStyle: .delta(backgroundColor: theme.colors.primary),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: theme.style.pagePadding,
            child: FadeTransition(
              opacity: entranceAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: Text(
                  title.toLowerCase(),
                  textAlign: .center,
                  style: theme.typography.display.xl4.copyWith(
                    color: theme.colors.primaryForeground,
                    fontFamily: kBrandFontFamily,
                    fontWeight: kBrandWordmarkWeight,
                    letterSpacing: kBrandWordmarkLetterSpacing,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
