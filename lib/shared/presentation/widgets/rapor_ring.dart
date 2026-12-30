import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

class RaporRing extends StatelessWidget {
  const RaporRing({
    super.key,
    required this.score,
    this.size = 64,
    this.activeColor,
    this.trackColor,
    this.textColor,
  });

  final int score;
  final double size;
  final Color? activeColor;
  final Color? trackColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final clamped = score.clamp(0, 100);
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RaporRingPainter(
          progress: clamped / 100.0,
          activeColor: activeColor ?? hc.primary,
          trackColor: trackColor ?? hc.surfaceContainerHigh,
        ),
        child: Center(
          child: Text(
            '$clamped',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: math.min(size * 0.28, 20.0),
              fontWeight: .w600,
              color: textColor ?? hc.ink,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}

class _RaporRingPainter extends CustomPainter {
  const _RaporRingPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final strokeWidth = size.width * 0.095;
    final rect = Rect.fromCircle(
      center: center,
      radius: size.width / 2 - strokeWidth / 2,
    );

    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..color = activeColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RaporRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.activeColor != activeColor ||
      oldDelegate.trackColor != trackColor;
}
