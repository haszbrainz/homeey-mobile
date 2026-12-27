import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';

class MaintenanceSchedulePage extends StatelessWidget {
  const MaintenanceSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final profile = context.select((AuthBloc b) => b.state.profile);

    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocBuilder<ResidentDashboardCubit, ResidentDashboardState>(
            builder: (context, state) {
              final nextDate =
                  state.data?.unitInfo.nextInspectionDate ??
                  DateTime(2026, 12, 10);
              final checklist =
                  state.data?.maintenanceChecklist ?? List.filled(4, false);

              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  const HomeeySubHeader(title: 'Jadwal perawatan'),
                  const SizedBox(height: 20),
                  GlassCard(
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
                              type: HomeeyMenuIconType.jadwal,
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
                                'Pemeriksaan rutin berikutnya',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                HomeeyFormatters.dateShort(nextDate),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Persiapan musim hujan',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  GlassCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Column(
                      children: List.generate(
                        HomeeyConstants.seasonalMaintenanceItems.length,
                        (i) => CheckboxListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                          value: checklist[i],
                          title: Text(
                            HomeeyConstants.seasonalMaintenanceItems[i],
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          onChanged: profile == null
                              ? null
                              : (_) => context
                                    .read<ResidentDashboardCubit>()
                                    .toggleChecklist(
                                      estateId: profile.estateId,
                                      unitCode: profile.unitCode ?? 'B-12',
                                      index: i,
                                    ),
                        ),
                      ),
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
