import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/security_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_role_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SecurityPosPage extends StatefulWidget {
  const SecurityPosPage({super.key});

  @override
  State<SecurityPosPage> createState() => _SecurityPosPageState();
}

class _SecurityPosPageState extends State<SecurityPosPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SecurityBloc>().add(const SecurityEvent.started());
    });
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;

    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocConsumer<SecurityBloc, SecurityState>(
            listener: (context, state) {
              if (state.successMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
                context.read<SecurityBloc>().add(
                  const SecurityEvent.clearFeedback(),
                );
              }
              if (state.errorMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
                context.read<SecurityBloc>().add(
                  const SecurityEvent.clearFeedback(),
                );
              }
            },
            builder: (context, state) {
              return RefreshIndicator(
                color: hc.primary,
                onRefresh: () async {
                  context.read<SecurityBloc>().add(
                    const SecurityEvent.refreshRequested(),
                  );
                },
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  children: [
                    const HomeeyRoleHeader(roleBadge: 'Pos Keamanan'),
                    const SizedBox(height: 20),
                    Text(
                      'Pos Keamanan',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    if (state.activeSosCount > 0) ...[
                      const SizedBox(height: 14),
                      GlassCard(
                        backgroundColor: hc.error,
                        child: Row(
                          children: [
                            const Icon(
                              LucideIcons.siren,
                              color: Colors.white,
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                '${state.activeSosCount} darurat aktif. Tanggapi segera.',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: .stretch,
                        children: [
                          Expanded(
                            child: _KpiTile(
                              label: 'Darurat aktif',
                              value: '${state.activeSosCount}',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _KpiTile(
                              label: 'Laporan warga aktif',
                              value: '${state.activeObservationCount}',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: .stretch,
                        children: [
                          Expanded(
                            child: _KpiTile(
                              label: 'Respons rata-rata',
                              value: state.avgSosResponseMinutesLabel,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: _KpiTile(
                              label: 'Target respons',
                              value: '5 mnt',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Laporan masuk',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 10),
                    if (state.isLoading && state.reports.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (state.reports.isEmpty)
                      GlassCard(
                        child: Text(
                          'Belum ada laporan masuk. Panggilan darurat dan laporan sekitar warga akan muncul otomatis di sini.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      )
                    else
                      ...state.reports.map((rep) {
                        final stageTone = rep.isResolved
                            ? StatusTone.ok
                            : (rep.isSos ? StatusTone.danger : StatusTone.warn);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: GlassCard(
                            backgroundColor: (!rep.isResolved && rep.isSos)
                                ? hc.errorSoft
                                : hc.surfaceContainer,
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: [
                                          StatusChip(
                                            label: rep.isSos
                                                ? 'DARURAT'
                                                : 'Kejadian sekitar',
                                            tone: rep.isSos
                                                ? StatusTone.danger
                                                : StatusTone.info,
                                          ),
                                          StatusChip(
                                            label: rep.currentStageLabel,
                                            tone: stageTone,
                                          ),
                                          if (rep.isLate)
                                            const StatusChip(
                                              label: 'Belum direspons',
                                              tone: .danger,
                                            ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      HomeeyFormatters.dateTimeShort(
                                        rep.createdAt,
                                      ),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  '${rep.reportType} di ${rep.isSos ? 'Unit ' : ''}${rep.targetLocation}',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                if (rep.description.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    rep.description,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                                const SizedBox(height: 6),
                                Text(
                                  'Dari ${rep.reporterDisplay}'
                                  '${rep.handlerName.isNotEmpty ? ' · Ditangani ${rep.handlerName}' : ''}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                if (rep.nextStageLabel != null) ...[
                                  const SizedBox(height: 12),
                                  PrimaryCtaButton(
                                    label: '${rep.nextStageLabel} →',
                                    variant: rep.isSos
                                        ? CtaVariant.sos
                                        : CtaVariant.outlined,
                                    isLoading: state.isSubmitting,
                                    onPressed: () =>
                                        context.read<SecurityBloc>().add(
                                          SecurityEvent.advancePressed(rep.id),
                                        ),
                                  ),
                                ],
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

class _KpiTile extends StatelessWidget {
  const _KpiTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisAlignment: .center,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: .ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 22,
              fontWeight: .w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
