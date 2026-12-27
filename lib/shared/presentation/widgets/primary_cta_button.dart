import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

enum CtaVariant { primary, outlined, sos }

/// Flat 48px-minimum button (`12px` radius) following DESIGN.md.
/// - `primary`: solid `#0F766E`, zero stroke, zero gradient.
/// - `outlined`: clean `#FFFFFF` with crisp 1px stroke (permitted on buttons).
/// - `sos`: solid `#B91C1C`, zero stroke.
class PrimaryCtaButton extends StatelessWidget {
  const PrimaryCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = CtaVariant.primary,
    this.isLoading = false,
    this.minHeight = 48,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final CtaVariant variant;
  final bool isLoading;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final enabled = onPressed != null && !isLoading;

    final (bg, fg, side) = switch (variant) {
      CtaVariant.primary => (hc.primary, hc.onPrimary, BorderSide.none),
      CtaVariant.sos => (hc.error, Colors.white, BorderSide.none),
      CtaVariant.outlined => (
        hc.surface,
        hc.ink,
        BorderSide(color: hc.buttonStroke, width: 1),
      ),
    };

    final child = Row(
      mainAxisAlignment: .center,
      mainAxisSize: .min,
      children: [
        if (isLoading) ...[
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          ),
          const SizedBox(width: 10),
        ] else if (icon != null) ...[
          Icon(icon, size: 20, color: fg),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            overflow: .ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: fg),
          ),
        ),
      ],
    );

    return AnimatedOpacity(
      duration: HomeeyTheme.stateChangeDuration,
      opacity: enabled ? 1.0 : 0.45,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: double.infinity,
          minHeight: minHeight,
        ),
        child: Material(
          color: bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: side,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
