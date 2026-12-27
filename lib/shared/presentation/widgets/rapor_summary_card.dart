import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Outer Rapor Rumah summary container wrapping the overall score header and
/// a 2x2 grid of 4 colorful area tiles (Atap, Dinding, Air, Listrik) with
/// thematic watermark illustrations and semantic status colors.
class RaporSummaryCard extends StatelessWidget {
  const RaporSummaryCard({
    super.key,
    required this.rapor,
    required this.activeReportCount,
    this.onTap,
  });

  final RaporRumah rapor;
  final int activeReportCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;

    return GlassCard(
      backgroundColor: hc.surfaceContainer,
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          // Header: Rapor Rumah + overall score
          Row(
            crossAxisAlignment: .start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Rapor Rumah',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(width: 8),
                        StatusChip(
                          label: rapor.band,
                          tone: StatusChip.toneForBand(rapor.band),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      activeReportCount > 0
                          ? '$activeReportCount laporan aktif sedang dipantau'
                          : 'Semua area rumah terpantau baik',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Row(
                crossAxisAlignment: .baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '${rapor.total}',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 32,
                      color: hc.primary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    '/100',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: hc.secondary,
                      fontWeight: .w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),

          // 2x2 colorful area metric cards (stroke-free, intrinsic height)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: .stretch,
              children: [
                Expanded(
                  child: _AreaMetricTile(
                    title: 'Atap',
                    score: rapor.atap,
                    icon: LucideIcons.house,
                    startColor: const Color(0xFF0D9488),
                    endColor: const Color(0xFF0F766E),
                    motif: _TileMotif.roofTiles,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _AreaMetricTile(
                    title: 'Dinding',
                    score: rapor.dinding,
                    icon: LucideIcons.brickWall,
                    startColor: const Color(0xFFDB2777),
                    endColor: const Color(0xFFBE185D),
                    motif: _TileMotif.brickWall,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: .stretch,
              children: [
                Expanded(
                  child: _AreaMetricTile(
                    title: 'Air',
                    score: rapor.air,
                    icon: LucideIcons.droplets,
                    startColor: const Color(0xFF6366F1),
                    endColor: const Color(0xFF4338CA),
                    motif: _TileMotif.waterWaves,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _AreaMetricTile(
                    title: 'Listrik',
                    score: rapor.listrik,
                    icon: LucideIcons.zap,
                    startColor: const Color(0xFFEA580C),
                    endColor: const Color(0xFFC2410C),
                    motif: _TileMotif.lightningBolt,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _TileMotif { roofTiles, brickWall, waterWaves, lightningBolt }

class _AreaStatusStyle {
  const _AreaStatusStyle({
    required this.label,
    required this.pillBg,
    required this.pillInk,
  });

  final String label;
  final Color pillBg;
  final Color pillInk;

  static _AreaStatusStyle forScore(int score) {
    if (score >= 85) {
      return const _AreaStatusStyle(
        label: 'Baik',
        pillBg: Color(0xFFDCFCE7),
        pillInk: Color(0xFF15803D),
      );
    }
    if (score >= 70) {
      return const _AreaStatusStyle(
        label: 'Tindakan',
        pillBg: Color(0xFFFEF9C3),
        pillInk: Color(0xFF854D0E),
      );
    }
    return const _AreaStatusStyle(
      label: 'Segera',
      pillBg: Color(0xFFFEE2E2),
      pillInk: Color(0xFFB91C1C),
    );
  }
}

class _AreaMetricTile extends StatelessWidget {
  const _AreaMetricTile({
    required this.title,
    required this.score,
    required this.icon,
    required this.startColor,
    required this.endColor,
    required this.motif,
  });

  final String title;
  final int score;
  final IconData icon;
  final Color startColor;
  final Color endColor;
  final _TileMotif motif;

  @override
  Widget build(BuildContext context) {
    final clamped = score.clamp(0, 100);
    final status = _AreaStatusStyle.forScore(clamped);

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [startColor, endColor],
          ),
        ),
        child: CustomPaint(
          painter: _TileBackdropPainter(motif: motif),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 17, color: Colors.white),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontSize: 15,
                              color: Colors.white,
                              fontWeight: .w700,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: .end,
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.bottomLeft,
                        child: Row(
                          crossAxisAlignment: .baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '$clamped',
                              style: Theme.of(context).textTheme.headlineLarge
                                  ?.copyWith(
                                    fontSize: 28,
                                    height: 1.0,
                                    color: Colors.white,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                            Text(
                              '/100',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    fontSize: 11.5,
                                    color: Colors.white.withValues(alpha: 0.88),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    // Status pill di kanan bawah (Hijau / Kuning / Merah, tanpa titik)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: status.pillBg,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(
                        status.label,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 11,
                          fontWeight: .w700,
                          color: status.pillInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Thematic translucent white background illustrations matching each house area:
/// - `roofTiles`: overlapping curved roof shingles (genteng)
/// - `brickWall`: staggered rounded brick wall pattern (dinding)
/// - `waterWaves`: graceful water droplet + layered wave ribbons (air)
/// - `lightningBolt`: bold stylized electric bolt + subtle aura (listrik)
class _TileBackdropPainter extends CustomPainter {
  const _TileBackdropPainter({required this.motif});

  final _TileMotif motif;

  @override
  void paint(Canvas canvas, Size size) {
    final soft = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final fainter = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Uniform scale unit prevents horizontal stretching on wide cards.
    final u = math.min(size.width, size.height);

    switch (motif) {
      case _TileMotif.roofTiles:
        // Single unified, smooth pitched roof + chimney silhouette (zero double overlap)
        final peakX = size.width - u * 0.34;
        final peakY = u * 0.08;
        final span = u * 0.56;
        final roofThickness = u * 0.24;

        final roofShape = Path()
          // Outer left eave up to peak
          ..moveTo(peakX - span, peakY + span * 0.72)
          ..lineTo(peakX, peakY)
          // Right slope up to chimney base
          ..lineTo(peakX + span * 0.36, peakY + span * 0.26)
          ..lineTo(peakX + span * 0.36, peakY + span * 0.04)
          ..lineTo(peakX + span * 0.58, peakY + span * 0.04)
          ..lineTo(peakX + span * 0.58, peakY + span * 0.42)
          // Continue to outer right eave
          ..lineTo(peakX + span, peakY + span * 0.72)
          // Thick roof fascia underside back to left eave
          ..lineTo(
            peakX + span - roofThickness * 0.65,
            peakY + span * 0.72 + roofThickness,
          )
          ..lineTo(peakX, peakY + roofThickness * 1.15)
          ..lineTo(
            peakX - span + roofThickness * 0.65,
            peakY + span * 0.72 + roofThickness,
          )
          ..close();

        canvas.drawPath(roofShape, soft);

      case _TileMotif.brickWall:
        // True-proportion staggered rounded bricks (dinding bata)
        final bw = u * 0.38;
        final bh = u * 0.19;
        final gap = u * 0.05;
        final startX = size.width - (bw * 2.55);

        for (var row = 0; row < 4; row++) {
          final y = u * 0.06 + row * (bh + gap);
          final stagger = row.isOdd ? (bw + gap) * 0.5 : 0.0;
          for (var col = 0; col < 3; col++) {
            final x = startX + col * (bw + gap) - stagger;
            canvas.drawRRect(
              RRect.fromRectAndRadius(
                Rect.fromLTWH(x, y, bw, bh),
                Radius.circular(u * 0.04),
              ),
              (row + col).isEven ? soft : fainter,
            );
          }
        }

      case _TileMotif.waterWaves:
        // Slender, graceful teardrop using uniform scale (never squashed!)
        void drawDroplet(double cx, double topY, double h, Paint paint) {
          final halfW = h * 0.36;
          final bellyY = topY + h * 0.66;
          final drop = Path()
            ..moveTo(cx, topY)
            ..cubicTo(
              cx + halfW * 0.18,
              topY + h * 0.22,
              cx + halfW,
              topY + h * 0.44,
              cx + halfW,
              bellyY,
            )
            ..cubicTo(
              cx + halfW,
              topY + h * 0.88,
              cx + halfW * 0.54,
              topY + h,
              cx,
              topY + h,
            )
            ..cubicTo(
              cx - halfW * 0.54,
              topY + h,
              cx - halfW,
              topY + h * 0.88,
              cx - halfW,
              bellyY,
            )
            ..cubicTo(
              cx - halfW,
              topY + h * 0.44,
              cx - halfW * 0.18,
              topY + h * 0.22,
              cx,
              topY,
            )
            ..close();
          canvas.drawPath(drop, paint);
        }

        // Main smooth teardrop on upper-right + delicate companion drop
        drawDroplet(size.width - u * 0.32, u * 0.06, u * 0.56, soft);
        drawDroplet(size.width - u * 0.66, u * 0.14, u * 0.28, fainter);

        // Gentle smooth water waves along the lower edge
        final wave1 = Path()
          ..moveTo(0, size.height - u * 0.26)
          ..cubicTo(
            size.width * 0.25,
            size.height - u * 0.36,
            size.width * 0.55,
            size.height - u * 0.14,
            size.width,
            size.height - u * 0.26,
          )
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        canvas.drawPath(wave1, fainter);

        final wave2 = Path()
          ..moveTo(0, size.height - u * 0.14)
          ..cubicTo(
            size.width * 0.32,
            size.height - u * 0.24,
            size.width * 0.68,
            size.height - u * 0.04,
            size.width,
            size.height - u * 0.16,
          )
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        canvas.drawPath(wave2, soft);

      case _TileMotif.lightningBolt:
        // Subtle aura + true-proportion stylized lightning bolt
        final cx = size.width - u * 0.38;
        canvas.drawCircle(Offset(cx, size.height * 0.46), u * 0.44, fainter);
        final bolt = Path()
          ..moveTo(cx + u * 0.08, -u * 0.02)
          ..lineTo(cx - u * 0.26, u * 0.50)
          ..lineTo(cx - u * 0.02, u * 0.50)
          ..lineTo(cx - u * 0.12, u * 1.00)
          ..lineTo(cx + u * 0.28, u * 0.40)
          ..lineTo(cx + u * 0.03, u * 0.40)
          ..close();
        canvas.drawPath(bolt, soft);
    }
  }

  @override
  bool shouldRepaint(covariant _TileBackdropPainter oldDelegate) =>
      oldDelegate.motif != motif;
}
