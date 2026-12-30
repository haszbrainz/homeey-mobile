import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/rapor_ring.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:homeey_mobile/shared/presentation/widgets/whatsapp_recap_sheet.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResidentHousePage extends StatelessWidget {
  const ResidentHousePage({super.key});

  static String _statusLabelForScore(int score) {
    if (score >= 85) return 'Baik';
    if (score >= 70) return 'Cukup';
    return 'Buruk';
  }

  static Color _barColorForScore(int score, HomeeyColors hc) {
    if (score >= 85) return hc.primary;
    if (score >= 70) return const Color(0xFFD97706);
    return hc.error;
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final profile = context.select((AuthBloc b) => b.state.profile);
    final dash = context.select((ResidentDashboardCubit c) => c.state.data);
    final tickets = context.select((ResidentTicketsBloc b) => b.state.tickets);

    final rapor = dash?.rapor ?? RaporRumah.perfect(profile?.unitCode ?? '');
    final areas = [
      ('Atap', rapor.atap),
      ('Dinding', rapor.dinding),
      ('Air', rapor.air),
      ('Listrik', rapor.listrik),
    ];

    final historyEntries = <(String title, DateTime date, String source)>[
      ...tickets.where((t) => t.isCompleted).map((t) {
        final cat = HomeeyConstants.categoryByCode(t.category);
        return (
          '${cat.label} · ${t.location}',
          t.confirmedAt ?? t.createdAt,
          'Laporan ${t.ticketNumber}',
        );
      }),
      ('Pemeriksaan rutin 6 bulan', DateTime(2026, 5, 10), 'Program kawasan'),
      (
        'Serah terima unit',
        dash?.unitInfo.handoverDate ?? DateTime(2025, 11, 20),
        'Developer',
      ),
    ]..sort((a, b) => b.$2.compareTo(a.$2));

    final overallLabel = _statusLabelForScore(rapor.total);
    final overallColor = _barColorForScore(rapor.total, hc);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
      children: [
        Text('Rumah', style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 16),
        GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Rapor Rumah',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        StatusChip(
                          label: overallLabel,
                          tone: StatusChip.toneForBand(overallLabel),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Nilai berdasarkan catatan perawatan dan pemeriksaan rutin rumah',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  RaporRing(
                    score: rapor.total,
                    size: 72,
                    activeColor: overallColor,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...areas.map((entry) {
                final (label, score) = entry;
                final barColor = _barColorForScore(score, hc);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 72,
                        child: Text(
                          label,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(fontWeight: .w500),
                        ),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(9999),
                          child: LinearProgressIndicator(
                            value: score / 100.0,
                            minHeight: 8,
                            backgroundColor: hc.surfaceContainerHigh,
                            valueColor: AlwaysStoppedAnimation(barColor),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 32,
                        child: Text(
                          '$score',
                          textAlign: .right,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontWeight: .w600,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          onTap: () => context.push('/resident/warranty'),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: hc.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: HomeeyMenuIcon(
                    type: HomeeyMenuIconType.garansi,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Garansi rumah',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Icon(LucideIcons.chevronRight, size: 18, color: hc.secondary),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          onTap: () {
            final unitCode = profile?.unitCode ?? '-';
            final warrantyEnd =
                dash?.unitInfo.warrantyEndDate ?? DateTime(2027, 11, 24);
            final recap = WhatsappShareHelper.formatHouseRecap(
              unitCode: unitCode,
              rapor: rapor,
              warrantyEndDate: warrantyEnd,
              tickets: tickets,
            );
            showWhatsappRecapSheet(
              context,
              title: 'Rekap ke WhatsApp',
              subtitle:
                  'Kirim ringkasan Rapor Rumah langsung ke nomor WhatsApp Anda.',
              message: recap,
              event: 'house_recap',
              userPhoneWa: profile?.phoneWa,
              consentWa: profile?.consentWa ?? true,
            );
          },
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: hc.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: HomeeyMenuIcon(
                    type: HomeeyMenuIconType.whatsapp,
                    size: 28,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Kirim rekap ke WhatsApp',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Rapor Rumah, sisa garansi, dan ringkasan laporan',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              Icon(LucideIcons.chevronRight, size: 18, color: hc.secondary),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Riwayat rumah',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
        ...historyEntries.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          item.$1,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${item.$3} · ${HomeeyFormatters.dateShort(item.$2)}',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const StatusChip(label: 'Selesai', tone: .ok),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
