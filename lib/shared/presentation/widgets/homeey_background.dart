import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

/// Flat, clean canvas background following DESIGN.md (zero gradients, zero blobs)
/// with seamless edge-to-edge system bar styling.
class HomeeyBackground extends StatelessWidget {
  const HomeeyBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final isDark = hc.mode == HomeeyThemeMode.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: isDark
            ? Brightness.light
            : Brightness.dark,
      ),
      child: ColoredBox(color: hc.surface, child: child),
    );
  }
}
