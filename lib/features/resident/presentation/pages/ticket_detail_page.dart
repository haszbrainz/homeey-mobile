import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/widgets/resident_widgets.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:homeey_mobile/shared/presentation/widgets/whatsapp_recap_sheet.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TicketDetailPage extends StatefulWidget {
  const TicketDetailPage({super.key, required this.ticketId});

  final String ticketId;

  @override
  State<TicketDetailPage> createState() => _TicketDetailPageState();
}

class _TicketDetailPageState extends State<TicketDetailPage> {
  bool _showFullLogs = false;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocConsumer<ResidentTicketsBloc, ResidentTicketsState>(
            listener: (context, state) {
              if (state.successMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
                final profile = context.read<AuthBloc>().state.profile;
                if (profile != null) {
                  context.read<ResidentDashboardCubit>().load(
                    estateId: profile.estateId,
                    unitCode: profile.unitCode ?? 'B-12',
                  );
                }
                context.read<ResidentTicketsBloc>().add(
                  const ResidentTicketsEvent.clearFeedback(),
                );
              }
              if (state.errorMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
                context.read<ResidentTicketsBloc>().add(
                  const ResidentTicketsEvent.clearFeedback(),
                );
              }
            },
            builder: (context, state) {
              Ticket? ticket;
              for (final t in state.tickets) {
                if (t.id == widget.ticketId) {
                  ticket = t;
                  break;
                }
              }

              if (ticket == null) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: .min,
                      children: [
                        Text(
                          'Laporan tidak ditemukan',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 12),
                        PrimaryCtaButton(
                          label: 'Kembali',
                          variant: .outlined,
                          onPressed: () => context.pop(),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final t = ticket;
              final cat = HomeeyConstants.categoryByCode(t.category);
              final statusTone = t.isCompleted
                  ? StatusTone.ok
                  : (t.stage >= 4 || t.stage < 2)
                  ? StatusTone.warn
                  : StatusTone.info;

              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  const HomeeySubHeader(title: 'Detail laporan'),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        'Laporan ${t.ticketNumber}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 13,
                          fontWeight: .w600,
                        ),
                      ),
                      StatusChip(label: t.statusLabel, tone: statusTone),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${cat.label} · ${t.location}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Blok ${t.unitCode} · ${HomeeyFormatters.dateTimeShort(t.createdAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    t.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (t.photoReportUrl != null &&
                      t.photoReportUrl!.startsWith('http')) ...[
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        t.photoReportUrl!,
                        height: 190,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    'Status penanganan',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  TicketTimelineWidget(ticket: t),
                  const SizedBox(height: 20),
                  Text(
                    'Petugas & jadwal',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  GlassCard(
                    child: Column(
                      children: [
                        Row(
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
                                  type: HomeeyMenuIconType.teknisi,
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
                                    t.technicianName.isNotEmpty
                                        ? t.technicianName
                                        : 'Belum ditugaskan',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    'Teknisi Homeey',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              'Perkiraan ditanggapi',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              'Maksimal 24 jam',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: .w600),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              'Tingkat penanganan',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            StatusChip(
                              label: HomeeyConstants.severityLabel(t.severity),
                              tone: StatusChip.toneForSeverity(t.severity),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (t.isWaitingConfirmation) ...[
                    const SizedBox(height: 20),
                    GlassCard(
                      backgroundColor: hc.primarySoft,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Apakah perbaikannya sudah beres?',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Konfirmasi jika masalah sudah selesai, atau minta teknisi mengecek ulang.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 14),
                          PrimaryCtaButton(
                            label: 'Sudah beres',
                            isLoading: state.isSubmitting,
                            onPressed: () =>
                                context.read<ResidentTicketsBloc>().add(
                                  ResidentTicketsEvent.confirmRequested(t.id),
                                ),
                          ),
                          const SizedBox(height: 10),
                          PrimaryCtaButton(
                            label: 'Minta cek ulang',
                            variant: .outlined,
                            onPressed: state.isSubmitting
                                ? null
                                : () => context.read<ResidentTicketsBloc>().add(
                                    ResidentTicketsEvent.reopenRequested(t.id),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  PrimaryCtaButton(
                    label: 'Kirim ringkasan ke WhatsApp',
                    icon: LucideIcons.messageCircle,
                    variant: .outlined,
                    onPressed: () {
                      final profile = context.read<AuthBloc>().state.profile;
                      showWhatsappRecapSheet(
                        context,
                        title: 'Ringkasan ke WhatsApp',
                        subtitle:
                            'Kirim status Laporan ${t.ticketNumber} langsung ke nomor WhatsApp Anda.',
                        message: WhatsappShareHelper.formatTicketRecap(t),
                        event: 'ticket_recap',
                        entityId: t.id,
                        userPhoneWa: profile?.phoneWa,
                        consentWa: profile?.consentWa ?? true,
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  PrimaryCtaButton(
                    label: _showFullLogs
                        ? 'Tutup catatan perjalanan'
                        : 'Lihat catatan perjalanan',
                    variant: .outlined,
                    onPressed: () =>
                        setState(() => _showFullLogs = !_showFullLogs),
                  ),
                  if (_showFullLogs) ...[
                    const SizedBox(height: 12),
                    GlassCard(
                      child: Column(
                        children: t.logs.reversed.map((l) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    l.label,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(fontWeight: .w600),
                                  ),
                                ),
                                Text(
                                  HomeeyFormatters.dateTimeShort(l.createdAt),
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
