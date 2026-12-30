import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResidentTicketsPage extends StatelessWidget {
  const ResidentTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return BlocBuilder<ResidentTicketsBloc, ResidentTicketsState>(
      builder: (context, state) {
        final filtered = state.tickets.where((t) {
          if (state.filter == 'Semua') return true;
          if (state.filter == 'Aktif') return !t.isCompleted;
          return t.isCompleted;
        }).toList();

        return RefreshIndicator(
          color: hc.primary,
          onRefresh: () async {
            context.read<ResidentTicketsBloc>().add(
              const ResidentTicketsEvent.loadRequested(),
            );
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Laporan saya',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  Material(
                    color: hc.primarySoft,
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => context.push('/resident/create-ticket'),
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: Icon(
                          LucideIcons.plus,
                          size: 20,
                          color: hc.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Stroke-free tonal segmented filter
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: hc.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: ['Aktif', 'Selesai', 'Semua'].map((tab) {
                    final active = state.filter == tab;
                    return Expanded(
                      child: Material(
                        color: active ? hc.surface : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => context.read<ResidentTicketsBloc>().add(
                            ResidentTicketsEvent.filterChanged(tab),
                          ),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 42),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 8,
                              ),
                              child: Center(
                                child: Text(
                                  tab,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        fontSize: 13.5,
                                        fontWeight: active ? .w600 : .w500,
                                        color: active
                                            ? hc.primary
                                            : hc.secondary,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              if (state.isLoading && state.tickets.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (filtered.isEmpty)
                GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Belum ada laporan di sini',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Semua laporan perbaikan rumah dan perkembangannya akan muncul di sini.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 16),
                      PrimaryCtaButton(
                        label: 'Buat laporan',
                        onPressed: () =>
                            context.push('/resident/create-ticket'),
                      ),
                    ],
                  ),
                )
              else
                ...filtered.map((t) {
                  final cat = HomeeyConstants.categoryByCode(t.category);
                  final tone = t.isCompleted
                      ? StatusTone.ok
                      : (t.stage >= 4 || t.stage < 2)
                      ? StatusTone.warn
                      : StatusTone.info;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      onTap: () => context.push('/resident/ticket/${t.id}'),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: hc.surface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: HomeeyMenuIcon.forCategory(
                                t.category,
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
                                  '${cat.label} · ${t.location}',
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontSize: 15),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Laporan ${t.ticketNumber} · ${HomeeyFormatters.dateShort(t.createdAt)}',
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        fontFeatures: const [
                                          FontFeature.tabularFigures(),
                                        ],
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusChip(label: t.statusLabel, tone: tone),
                          const SizedBox(width: 4),
                          Icon(
                            LucideIcons.chevronRight,
                            size: 16,
                            color: hc.secondary,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
            ],
          ),
        );
      },
    );
  }
}
