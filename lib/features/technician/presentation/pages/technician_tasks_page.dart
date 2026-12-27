import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/technician/presentation/bloc/technician_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_role_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TechnicianTasksPage extends StatefulWidget {
  const TechnicianTasksPage({super.key});

  @override
  State<TechnicianTasksPage> createState() => _TechnicianTasksPageState();
}

class _TechnicianTasksPageState extends State<TechnicianTasksPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TechnicianBloc>().add(const TechnicianEvent.loadTasks());
    });
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final profile = context.select((AuthBloc b) => b.state.profile);

    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocConsumer<TechnicianBloc, TechnicianState>(
            listener: (context, state) {
              if (state.successMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
                context.read<TechnicianBloc>().add(
                  const TechnicianEvent.clearFeedback(),
                );
              }
              if (state.errorMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
                context.read<TechnicianBloc>().add(
                  const TechnicianEvent.clearFeedback(),
                );
              }
            },
            builder: (context, state) {
              return RefreshIndicator(
                color: hc.primary,
                onRefresh: () async {
                  context.read<TechnicianBloc>().add(
                    const TechnicianEvent.loadTasks(),
                  );
                },
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  children: [
                    const HomeeyRoleHeader(roleBadge: 'Teknisi'),
                    const SizedBox(height: 20),
                    Text(
                      'Tugas hari ini',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${profile?.fullName ?? 'Teknisi'} · ${HomeeyConstants.estateName}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    GlassCard(
                      backgroundColor: state.isOfflineMode
                          ? hc.warnBg
                          : hc.surfaceContainer,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: state.isOfflineMode,
                        onChanged: (v) => context.read<TechnicianBloc>().add(
                          TechnicianEvent.offlineModeToggled(v),
                        ),
                        title: Text(
                          'Mode tanpa internet',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: state.isOfflineMode
                                    ? hc.warnInk
                                    : hc.ink,
                              ),
                        ),
                        subtitle: Text(
                          state.isOfflineMode
                              ? 'Catatan disimpan di HP (${state.pendingQueue.length} menunggu dikirim).'
                              : 'Terhubung ke internet. Pembaruan langsung terkirim.',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: state.isOfflineMode
                                    ? hc.warnInk
                                    : hc.secondary,
                              ),
                        ),
                      ),
                    ),
                    if (!state.isOfflineMode &&
                        state.pendingQueue.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      PrimaryCtaButton(
                        label:
                            'Kirim ${state.pendingQueue.length} catatan tertunda',
                        icon: LucideIcons.refreshCw,
                        variant: .outlined,
                        isLoading: state.isSubmitting,
                        onPressed: () => context.read<TechnicianBloc>().add(
                          const TechnicianEvent.syncRequested(),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    Text(
                      'Daftar tugas (${state.tasks.length})',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 10),
                    if (state.isLoading && state.tasks.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (state.tasks.isEmpty)
                      GlassCard(
                        child: Text(
                          'Belum ada tugas aktif. Tugas baru yang ditugaskan Pengelola akan tampil di sini.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      )
                    else
                      ...state.tasks.map((t) {
                        final cat = HomeeyConstants.categoryByCode(t.category);
                        final hasPending = state.hasPendingFor(t.id);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: GlassCard(
                            onTap: () =>
                                context.push('/technician/task/${t.id}'),
                            child: Row(
                              children: [
                                Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    color: hc.surface,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: HomeeyMenuIcon.forCategory(
                                      t.category,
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
                                        '${cat.label} · ${t.unitCode}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Laporan ${t.ticketNumber} · ${t.location}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                      const SizedBox(height: 8),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: [
                                          StatusChip(
                                            label:
                                                HomeeyConstants.severityLabel(
                                                  t.severity,
                                                ),
                                            tone: StatusChip.toneForSeverity(
                                              t.severity,
                                            ),
                                          ),
                                          StatusChip(
                                            label: t.statusLabel,
                                            tone: t.stage >= 4
                                                ? StatusTone.warn
                                                : StatusTone.ok,
                                          ),
                                          if (hasPending)
                                            const StatusChip(
                                              label: 'Belum terkirim',
                                              tone: .warn,
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  LucideIcons.chevronRight,
                                  size: 18,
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
          ),
        ),
      ),
    );
  }
}
