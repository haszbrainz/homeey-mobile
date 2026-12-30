import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_community_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_home_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_house_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_profile_page.dart';
import 'package:homeey_mobile/features/resident/presentation/pages/resident_tickets_page.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/features/services/presentation/bloc/services_cubit.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResidentShellPage extends StatefulWidget {
  const ResidentShellPage({super.key});

  @override
  State<ResidentShellPage> createState() => _ResidentShellPageState();
}

class _ResidentShellPageState extends State<ResidentShellPage> {
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profile = context.read<AuthBloc>().state.profile;
      if (profile != null) {
        context.read<ResidentDashboardCubit>().load(
          estateId: profile.estateId,
          unitCode: profile.unitCode ?? 'B-12',
        );
        context.read<ResidentTicketsBloc>().add(
          const ResidentTicketsEvent.loadRequested(),
        );
        context.read<SafetyBloc>().add(const SafetyEvent.loadMyReports());
        context.read<ServicesCubit>().load(
          unitCode: profile.unitCode ?? 'B-12',
        );
      }
    });
  }

  void _selectTab(int idx) => setState(() => _tabIndex = idx);

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final isDark = hc.mode == HomeeyThemeMode.dark;
    final navBg = isDark ? const Color(0xFF1E293B) : hc.ink;
    const navInactiveFg = Color(0xFFCBD5E1);

    const navItems = [
      (LucideIcons.house, 'Beranda'),
      (LucideIcons.clipboardList, 'Laporan'),
      (LucideIcons.houseHeart, 'Rumah'),
      (LucideIcons.shield, 'Kawasan'),
      (LucideIcons.user, 'Profil'),
    ];

    return HomeeyBackground(
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        body: SafeArea(
          bottom: false,
          child: IndexedStack(
            index: _tabIndex,
            children: [
              ResidentHomePage(onSelectTab: _selectTab),
              const ResidentTicketsPage(),
              const ResidentHousePage(),
              const ResidentCommunityPage(),
              const ResidentProfilePage(),
            ],
          ),
        ),
        // Clean, stroke-free floating capsule navbar
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: navBg,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.34 : 0.14),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Row(
                  children: List.generate(navItems.length, (i) {
                    final (icon, label) = navItems[i];
                    final active = _tabIndex == i;
                    final fg = active ? hc.onPrimary : navInactiveFg;
                    return Expanded(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _selectTab(i),
                          borderRadius: BorderRadius.circular(22),
                          child: AnimatedContainer(
                            duration: HomeeyTheme.stateChangeDuration,
                            curve: HomeeyTheme.easeOutCurve,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: active ? hc.primary : Colors.transparent,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Column(
                              mainAxisSize: .min,
                              mainAxisAlignment: .center,
                              children: [
                                Icon(icon, size: 20, color: fg),
                                const SizedBox(height: 3),
                                Text(
                                  label,
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        fontSize: 11,
                                        color: fg,
                                        fontWeight: active ? .w600 : .w500,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
