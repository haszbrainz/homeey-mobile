import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';

enum StatusTone { ok, warn, info, danger }

/// Stroke-free tonal status badge (`label-sm`: 12px Medium).
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    this.tone = StatusTone.info,
  });

  final String label;
  final StatusTone tone;

  static StatusTone toneForBand(String band) => switch (band) {
    'Baik' => StatusTone.ok,
    'Cukup' || 'Perlu Cek' => StatusTone.warn,
    _ => StatusTone.danger,
  };

  static StatusTone toneForSeverity(String severity) => switch (severity) {
    'tinggi' => StatusTone.danger,
    'sedang' => StatusTone.warn,
    _ => StatusTone.info,
  };

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final (bg, fg) = switch (tone) {
      StatusTone.ok => (hc.okBg, hc.okInk),
      StatusTone.warn => (hc.warnBg, hc.warnInk),
      StatusTone.info => (hc.infoBg, hc.infoInk),
      StatusTone.danger => (hc.dangerBg, hc.dangerInk),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: fg, fontWeight: .w600),
      ),
    );
  }
}
