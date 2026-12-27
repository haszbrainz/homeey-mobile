import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

class HomeeyLogo extends StatelessWidget {
  const HomeeyLogo({super.key, this.size = 32, this.showSubtitle = false});

  final double size;
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Row(
      mainAxisSize: .min,
      children: [
        HomeeyLogoMark(size: size + 6),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Text(
              'Homeey',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: hc.ink,
                fontWeight: .w700,
                height: 1.1,
              ),
            ),
            if (showSubtitle)
              Text(
                'Perawatan & keamanan hunian',
                style: Theme.of(context).textTheme.labelSmall,
              ),
          ],
        ),
      ],
    );
  }
}

/// Crisp vector rendering of the official Homeey house + leaf brand mark.
/// Supports independent [archProgress] and [leafProgress] for animated splash choreography.
class HomeeyLogoMark extends StatelessWidget {
  const HomeeyLogoMark({
    super.key,
    this.size = 44,
    this.archProgress = 1.0,
    this.leafProgress = 1.0,
  });

  final double size;
  final double archProgress;
  final double leafProgress;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: HomeeyLogoMarkPainter(
          archProgress: archProgress,
          leafProgress: leafProgress,
        ),
      ),
    );
  }
}

class HomeeyLogoMarkPainter extends CustomPainter {
  const HomeeyLogoMarkPainter({
    this.archProgress = 1.0,
    this.leafProgress = 1.0,
  });

  final double archProgress;
  final double leafProgress;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 100.0;
    final dx = (size.width - 100.0 * s) / 2.0;
    final dy = (size.height - 100.0 * s) / 2.0;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(s, s);

    if (archProgress > 0.001) {
      final a = archProgress.clamp(0.0, 1.0);
      canvas.save();
      final scale = 0.88 + 0.12 * a;
      canvas.translate(50, 48);
      canvas.scale(scale, scale);
      canvas.translate(-50, -48);

      final archPath = _buildArchPath();
      final archPaint = Paint()
        ..style = PaintingStyle.fill
        ..isAntiAlias = true
        ..shader = ui.Gradient.linear(
          const Offset(50, 6),
          const Offset(50, 90),
          [
            Color.fromRGBO(94, 192, 98, a),
            Color.fromRGBO(67, 158, 77, a),
            Color.fromRGBO(34, 109, 56, a),
            Color.fromRGBO(14, 59, 31, a),
          ],
          const [0.0, 0.32, 0.70, 1.0],
        );
      canvas.drawPath(archPath, archPaint);

      final highlightPaint = Paint()
        ..style = PaintingStyle.fill
        ..isAntiAlias = true
        ..shader = ui.Gradient.linear(
          const Offset(42, 4),
          const Offset(56, 54),
          [
            Color.fromRGBO(137, 219, 134, 0.42 * a),
            const Color.fromRGBO(34, 109, 56, 0.0),
          ],
        );
      canvas.drawPath(archPath, highlightPaint);
      canvas.restore();
    }

    if (leafProgress > 0.001) {
      final l = leafProgress.clamp(0.0, 1.0);
      canvas.save();
      final leafScale = 0.78 + 0.22 * l;
      final lift = (1.0 - l) * 8.0;
      canvas.translate(49, 74 + lift);
      canvas.scale(leafScale, leafScale);
      canvas.translate(-49, -74);

      final leafPath = _buildLeafPath();
      final leafPaint = Paint()
        ..style = PaintingStyle.fill
        ..isAntiAlias = true
        ..shader = ui.Gradient.linear(
          const Offset(25, 54),
          const Offset(72, 92),
          [
            Color.fromRGBO(90, 192, 96, l),
            Color.fromRGBO(53, 140, 69, l),
            Color.fromRGBO(21, 77, 40, l),
          ],
          const [0.0, 0.45, 1.0],
        );
      canvas.drawPath(leafPath, leafPaint);

      final leafLightPath = _buildLeafHighlightPath();
      final leafLightPaint = Paint()
        ..style = PaintingStyle.fill
        ..isAntiAlias = true
        ..shader = ui.Gradient.linear(
          const Offset(30, 52),
          const Offset(62, 85),
          [
            Color.fromRGBO(118, 209, 118, 0.78 * l),
            Color.fromRGBO(69, 164, 80, 0.28 * l),
            const Color.fromRGBO(33, 108, 55, 0.0),
          ],
          const [0.0, 0.65, 1.0],
        );
      canvas.drawPath(leafLightPath, leafLightPaint);

      final veinPath = Path()
        ..moveTo(36.4, 89.4)
        ..cubicTo(43.0, 78.8, 50.8, 68.8, 60.4, 60.0);
      canvas.drawPath(
        veinPath,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.15
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true
          ..color = Color.fromRGBO(22, 78, 40, 0.16 * l),
      );
      canvas.restore();
    }

    canvas.restore();
  }

  static Path _buildArchPath() {
    return Path()
      ..moveTo(50.0, 6.5)
      ..cubicTo(53.6, 6.5, 57.1, 7.7, 60.0, 10.0)
      ..lineTo(87.8, 32.0)
      ..cubicTo(91.1, 34.6, 93.0, 38.6, 93.0, 42.8)
      ..lineTo(93.0, 69.2)
      ..cubicTo(93.0, 74.2, 90.6, 78.9, 86.5, 81.8)
      ..lineTo(78.6, 87.6)
      ..lineTo(78.6, 59.8)
      ..cubicTo(78.6, 57.1, 77.3, 54.6, 75.2, 53.0)
      ..lineTo(51.4, 34.4)
      ..cubicTo(50.6, 33.8, 49.4, 33.8, 48.6, 34.4)
      ..lineTo(24.8, 53.0)
      ..cubicTo(22.7, 54.6, 21.4, 57.1, 21.4, 59.8)
      ..lineTo(21.4, 87.6)
      ..lineTo(13.5, 81.8)
      ..cubicTo(9.4, 78.9, 7.0, 74.2, 7.0, 69.2)
      ..lineTo(7.0, 42.8)
      ..cubicTo(7.0, 38.6, 8.9, 34.6, 12.2, 32.0)
      ..lineTo(40.0, 10.0)
      ..cubicTo(42.9, 7.7, 46.4, 6.5, 50.0, 6.5)
      ..close();
  }

  static Path _buildLeafPath() {
    return Path()
      ..moveTo(33.2, 95.5)
      ..cubicTo(34.2, 89.2, 34.1, 82.8, 34.3, 75.8)
      ..cubicTo(34.6, 62.6, 43.2, 53.2, 57.2, 53.0)
      ..cubicTo(62.8, 52.9, 66.2, 55.6, 66.4, 60.8)
      ..cubicTo(66.8, 73.2, 61.6, 84.8, 47.6, 88.6)
      ..cubicTo(42.4, 90.0, 37.6, 92.6, 33.2, 95.5)
      ..close();
  }

  static Path _buildLeafHighlightPath() {
    return Path()
      ..moveTo(33.2, 95.5)
      ..cubicTo(34.2, 89.2, 34.1, 82.8, 34.3, 75.8)
      ..cubicTo(34.6, 62.6, 43.2, 53.2, 57.2, 53.0)
      ..cubicTo(61.0, 52.9, 63.8, 54.2, 65.1, 56.8)
      ..cubicTo(55.2, 62.8, 44.2, 74.6, 33.2, 95.5)
      ..close();
  }

  @override
  bool shouldRepaint(covariant HomeeyLogoMarkPainter oldDelegate) =>
      oldDelegate.archProgress != archProgress ||
      oldDelegate.leafProgress != leafProgress;
}
