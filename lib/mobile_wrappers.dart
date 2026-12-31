import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

bool get _isAndroid =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

class MobileThemeWrapper extends StatelessWidget {
  final Widget child;

  const MobileThemeWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!_isAndroid) return child;
    final base = Theme.of(context);
    final seed = base.colorScheme.primary;
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: base.brightness,
    );
    return Theme(
      data: base.copyWith(
        useMaterial3: true,
        colorScheme: scheme,
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.padded,
        cardTheme: base.cardTheme.copyWith(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: const Size(0, 36),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: const Size(0, 36),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: const Size(0, 36),
          ),
        ),
      ),
      child: child,
    );
  }
}

class MobileBackWrapper extends StatelessWidget {
  final Widget child;
  final GoRouter router;

  const MobileBackWrapper({
    super.key,
    required this.child,
    required this.router,
  });

  @override
  Widget build(BuildContext context) {
    if (!_isAndroid) return child;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final loc = router.routerDelegate.currentConfiguration.uri.path;
        final isHome = loc.isEmpty ||
            loc == '/' ||
            loc == '/home' ||
            loc == '/tools' ||
            loc == '/all-tools';
        if (!isHome) {
          if (router.canPop()) {
            router.pop();
          } else {
            router.go('/');
          }
        } else {
          SystemNavigator.pop();
        }
      },
      child: child,
    );
  }
}
