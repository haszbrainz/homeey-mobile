import 'package:flutter/material.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TicketTimelineWidget extends StatelessWidget {
  const TicketTimelineWidget({super.key, required this.ticket});

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    const stages = HomeeyConstants.ticketStageLabels;

    return GlassCard(
      child: Column(
        children: List.generate(stages.length, (i) {
          final isReached = i <= ticket.stage;
          final isCurrent = !ticket.isCompleted && i == ticket.stage;
          final isDoneDot = ticket.isCompleted || (isReached && !isCurrent);

          TicketLog? matchedLog;
          for (final l in ticket.logs.reversed) {
            if (l.stage == i) {
              matchedLog = l;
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
                          color: isDoneDot
                              ? hc.primary
                              : isCurrent
                              ? hc.primarySoft
                              : hc.surfaceContainerHigh,
                        ),
                        child: isDoneDot
                            ? Icon(
                                LucideIcons.check,
                                size: 12,
                                color: hc.onPrimary,
                              )
                            : isCurrent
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
                      if (i < stages.length - 1)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            color: isDoneDot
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
                      bottom: i < stages.length - 1 ? 16 : 0,
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          stages[i],
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontWeight: .w600,
                                color: isReached ? hc.ink : hc.secondary,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          matchedLog != null
                              ? '${matchedLog.label} · ${HomeeyFormatters.dateTimeShort(matchedLog.createdAt)}'
                              : 'Menunggu tahap berikutnya',
                          style: Theme.of(context).textTheme.labelSmall,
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
    );
  }
}
