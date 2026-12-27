import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/safety/domain/entities/safety_report.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

class SafetyReportDetailPage extends StatelessWidget {
  const SafetyReportDetailPage({super.key, required this.reportId});

  final String reportId;

  Future<void> _dial(String number) async {
    final uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocBuilder<SafetyBloc, SafetyState>(
            builder: (context, state) {
              SafetyReport? report;
              for (final r in state.myReports) {
                if (r.id == reportId) {
                  report = r;
                  break;
                }
              }

              if (report == null) {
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

              final rep = report;
              final stageTone = rep.isResolved
                  ? StatusTone.ok
                  : (rep.isSos ? StatusTone.danger : StatusTone.warn);

              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  const HomeeySubHeader(title: 'Detail laporan'),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      StatusChip(
                        label: rep.isSos ? 'DARURAT' : 'Kejadian sekitar',
                        tone: rep.isSos ? StatusTone.danger : StatusTone.info,
                      ),
                      StatusChip(label: rep.currentStageLabel, tone: stageTone),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rep.reportType,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${rep.isSos ? 'Unit ' : ''}${rep.targetLocation} · ${HomeeyFormatters.dateTimeShort(rep.createdAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  if (rep.description.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      rep.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    'Status penanganan',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  GlassCard(
                    child: Column(
                      children: List.generate(rep.stageLabels.length, (i) {
                        final reached = i <= rep.stage;
                        final current = i == rep.stage && !rep.isResolved;
                        final doneDot = reached && !current;
                        SafetyLog? log;
                        for (final l in rep.logs.reversed) {
                          if (l.stage == i) {
                            log = l;
                            break;
                          }
                        }
                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: .start,
                            children: [
                              SizedBox(
                                width: 24,
                                child: Column(
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: doneDot
                                            ? hc.primary
                                            : current
                                            ? hc.primarySoft
                                            : hc.surfaceContainerHigh,
                                      ),
                                      child: doneDot
                                          ? Icon(
                                              LucideIcons.check,
                                              size: 12,
                                              color: hc.onPrimary,
                                            )
                                          : current
                                          ? Center(
                                              child: Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: hc.primary,
                                                ),
                                              ),
                                            )
                                          : null,
                                    ),
                                    if (i < rep.stageLabels.length - 1)
                                      Expanded(
                                        child: Container(
                                          width: 2,
                                          margin: const EdgeInsets.symmetric(
                                            vertical: 4,
                                          ),
                                          color: doneDot
                                              ? hc.primary
                                              : hc.surfaceContainerHigh,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    bottom: i < rep.stageLabels.length - 1
                                        ? 16
                                        : 0,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: .start,
                                    children: [
                                      Text(
                                        rep.stageLabels[i],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: .w600,
                                              color: reached
                                                  ? hc.ink
                                                  : hc.secondary,
                                            ),
                                      ),
                                      Text(
                                        log != null
                                            ? HomeeyFormatters.dateTimeShort(
                                                log.createdAt,
                                              )
                                            : 'Menunggu',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelSmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 16),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              'Petugas',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              rep.handlerName.isNotEmpty
                                  ? rep.handlerName
                                  : 'Belum ada',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        if (!rep.isSos)
                          Text(
                            'Identitas Anda tidak dibagikan ke penghuni yang dilaporkan.'
                            '${rep.isAnonymous ? ' Laporan ini dikirim anonim.' : ''}',
                            style: Theme.of(context).textTheme.labelSmall,
                          )
                        else
                          Wrap(
                            spacing: 8,
                            children: ['112', '113', '118']
                                .map(
                                  (phone) => OutlinedButton.icon(
                                    onPressed: () => _dial(phone),
                                    icon: Icon(
                                      LucideIcons.phone,
                                      size: 15,
                                      color: hc.error,
                                    ),
                                    label: Text(
                                      phone,
                                      style: TextStyle(
                                        color: hc.error,
                                        fontWeight: .w600,
                                      ),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: hc.surface,
                                      side: BorderSide(
                                        color: hc.error.withValues(alpha: 0.45),
                                      ),
                                      minimumSize: const Size(0, 44),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
