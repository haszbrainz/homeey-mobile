import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

/// Stroke-free tonal surface container (`#F7FAF9` on `#FFFFFF`, `12px` radius).
/// Zero borders, zero drop shadows, zero glass blur per DESIGN.md.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 12,
    this.borderColor,
    this.backgroundColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  /// Kept only for API compatibility; intentionally ignored so cards stay stroke-free.
  final Color? borderColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final radius = BorderRadius.circular(borderRadius);
    final fill = backgroundColor ?? hc.surfaceContainer;

    if (onTap == null) {
      return Container(
        padding: padding,
        decoration: BoxDecoration(color: fill, borderRadius: radius),
        child: child,
      );
    }

    return Material(
      color: fill,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
