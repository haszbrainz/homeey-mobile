import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResidentCommunityPage extends StatelessWidget {
  const ResidentCommunityPage({super.key});

  HomeeyMenuIconType _menuIconFor(String key) => switch (key) {
    'sun' => HomeeyMenuIconType.cuaca,
    'bolt' => HomeeyMenuIconType.gangguanListrik,
    _ => HomeeyMenuIconType.kawasan,
  };

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final profile = context.select((AuthBloc b) => b.state.profile);
    final dash = context.select((ResidentDashboardCubit c) => c.state.data);
    final announcements = dash?.announcements ?? const [];
    final managerPhone = dash?.unitInfo.managerPhone ?? '6281200000001';

    return BlocBuilder<SafetyBloc, SafetyState>(
      builder: (context, safetyState) {
        return RefreshIndicator(
          color: hc.primary,
          onRefresh: () async {
            context.read<SafetyBloc>().add(const SafetyEvent.loadMyReports());
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
            children: [
              Text('Kawasan', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              // Safety actions first in high clarity
              GlassCard(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Keamanan lingkungan',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Hubungi Pos Keamanan saat darurat atau laporkan kejadian sekitar secara anonim.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 14),
                    PrimaryCtaButton(
                      label: 'Panggil bantuan darurat',
                      icon: LucideIcons.siren,
                      variant: .sos,
                      onPressed: () => context.push('/resident/sos'),
                    ),
                    const SizedBox(height: 10),
                    PrimaryCtaButton(
                      label: 'Laporkan kejadian sekitar',
                      variant: .outlined,
                      onPressed: () => context.push('/resident/observation'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Pengumuman kawasan',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              ...announcements.map(
                (ann) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: hc.surface,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: HomeeyMenuIcon(
                              type: _menuIconFor(ann.icon),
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
                                ann.title,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleMedium?.copyWith(fontSize: 15),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                ann.scheduleLabel,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Laporan keamanan saya',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              if (safetyState.myReports.isEmpty)
                GlassCard(
                  child: Text(
                    'Belum ada laporan keamanan. Riwayat panggilan darurat dan laporan sekitar akan muncul di sini.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                )
              else
                ...safetyState.myReports.map((rep) {
                  final tone = rep.isResolved
                      ? StatusTone.ok
                      : (rep.isSos ? StatusTone.danger : StatusTone.warn);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      onTap: () => context.push('/resident/safety/${rep.id}'),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  '${rep.isSos ? 'Darurat' : 'Kejadian sekitar'} · ${rep.reportType}',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  HomeeyFormatters.dateTimeShort(rep.createdAt),
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusChip(label: rep.currentStageLabel, tone: tone),
                        ],
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 20),
              GlassCard(
                onTap: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final greeting = WhatsappShareHelper.formatManagerGreeting(
                    residentName: profile?.fullName ?? 'Penghuni',
                    unitCode: profile?.unitCode ?? '',
                  );
                  final opened = await WhatsappShareHelper.openWhatsApp(
                    message: greeting,
                    phone: managerPhone,
                  );
                  if (!opened) {
                    messenger.showSnackBar(
                      const SnackBar(
                        content: Text(
                          'WhatsApp tidak ditemukan. Pesan pembuka sudah disalin ke papan klip.',
                        ),
                      ),
                    );
                  }
                },
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: hc.surface,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: HomeeyMenuIcon(
                          type: HomeeyMenuIconType.whatsapp,
                          size: 30,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Kantor Pengelola',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Ketuk untuk kirim pesan lewat WhatsApp',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const StatusChip(label: 'Chat WA', tone: .ok),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
