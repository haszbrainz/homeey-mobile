import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/features/services/presentation/bloc/services_cubit.dart';
import 'package:homeey_mobile/features/services/presentation/pages/estate_service_order_page.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/rapor_summary_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class _HomeNeedTile {
  const _HomeNeedTile({
    required this.label,
    required this.iconType,
    required this.route,
  });

  final String label;
  final HomeeyMenuIconType iconType;
  final String route;
}

class ResidentHomePage extends StatefulWidget {
  const ResidentHomePage({super.key, required this.onSelectTab});

  final ValueChanged<int> onSelectTab;

  @override
  State<ResidentHomePage> createState() => _ResidentHomePageState();
}

class _ResidentHomePageState extends State<ResidentHomePage> {
  int _needTab = 0; // 0 = Populer, 1 = Jasa, 2 = Perbaikan

  static const List<_HomeNeedTile> _popularTiles = [
    _HomeNeedTile(
      label: 'Pesan Galon',
      iconType: HomeeyMenuIconType.galon,
      route: '/resident/service/galon_gas',
    ),
    _HomeNeedTile(
      label: 'Laundry',
      iconType: HomeeyMenuIconType.laundry,
      route: '/resident/service/laundry',
    ),
    _HomeNeedTile(
      label: 'Bersih Rumah',
      iconType: HomeeyMenuIconType.bersihRumah,
      route: '/resident/service/bersih_rumah',
    ),
    _HomeNeedTile(
      label: 'Servis AC',
      iconType: HomeeyMenuIconType.servisAc,
      route: '/resident/service/servis_ac',
    ),
    _HomeNeedTile(
      label: 'Kebocoran Air',
      iconType: HomeeyMenuIconType.kebocoranAir,
      route: '/resident/create-ticket?category=kebocoran_air',
    ),
    _HomeNeedTile(
      label: 'Gangguan Listrik',
      iconType: HomeeyMenuIconType.gangguanListrik,
      route: '/resident/create-ticket?category=gangguan_listrik',
    ),
  ];

  static const List<_HomeNeedTile> _serviceTiles = [
    _HomeNeedTile(
      label: 'Pesan Galon',
      iconType: HomeeyMenuIconType.galon,
      route: '/resident/service/galon_gas',
    ),
    _HomeNeedTile(
      label: 'Laundry',
      iconType: HomeeyMenuIconType.laundry,
      route: '/resident/service/laundry',
    ),
    _HomeNeedTile(
      label: 'Bersih Rumah',
      iconType: HomeeyMenuIconType.bersihRumah,
      route: '/resident/service/bersih_rumah',
    ),
    _HomeNeedTile(
      label: 'Servis AC',
      iconType: HomeeyMenuIconType.servisAc,
      route: '/resident/service/servis_ac',
    ),
    _HomeNeedTile(
      label: 'Taman & Rumput',
      iconType: HomeeyMenuIconType.taman,
      route: '/resident/service/taman_rumput',
    ),
    _HomeNeedTile(
      label: 'Cuci Kendaraan',
      iconType: HomeeyMenuIconType.cuciKendaraan,
      route: '/resident/service/cuci_kendaraan',
    ),
  ];

  static const List<_HomeNeedTile> _repairTiles = [
    _HomeNeedTile(
      label: 'Kebocoran Air',
      iconType: HomeeyMenuIconType.kebocoranAir,
      route: '/resident/create-ticket?category=kebocoran_air',
    ),
    _HomeNeedTile(
      label: 'Kerusakan Bangunan',
      iconType: HomeeyMenuIconType.kerusakanBangunan,
      route: '/resident/create-ticket?category=kerusakan_bangunan',
    ),
    _HomeNeedTile(
      label: 'Gangguan Listrik',
      iconType: HomeeyMenuIconType.gangguanListrik,
      route: '/resident/create-ticket?category=gangguan_listrik',
    ),
    _HomeNeedTile(
      label: 'Kelembapan & Jamur',
      iconType: HomeeyMenuIconType.kelembapanJamur,
      route: '/resident/create-ticket?category=kelembapan_jamur',
    ),
    _HomeNeedTile(
      label: 'Drainase & Genangan',
      iconType: HomeeyMenuIconType.drainaseGenangan,
      route: '/resident/create-ticket?category=drainase_genangan',
    ),
    _HomeNeedTile(
      label: 'Lainnya',
      iconType: HomeeyMenuIconType.lainnya,
      route: '/resident/create-ticket?category=lainnya',
    ),
  ];

  List<_HomeNeedTile> get _currentTiles => switch (_needTab) {
    1 => _serviceTiles,
    2 => _repairTiles,
    _ => _popularTiles,
  };

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final profile = context.select((AuthBloc b) => b.state.profile);
    if (profile == null) return const SizedBox.shrink();

    return BlocBuilder<ResidentDashboardCubit, ResidentDashboardState>(
      builder: (context, state) {
        final rawData = state.data;
        final data =
            rawData != null && rawData.rapor.unitCode == profile.unitCode
            ? rawData
            : null;
        final rapor = data?.rapor ?? RaporRumah.perfect(profile.unitCode ?? '');
        final tickets = context.select(
          (ResidentTicketsBloc b) => b.state.tickets,
        );
        final activeTickets = tickets.where((t) => !t.isCompleted).toList();
        final activeOrders = context.select(
          (ServicesCubit c) => c.state.activeOrders,
        );
        final warrantyEnd =
            data?.unitInfo.warrantyEndDate ?? DateTime(2027, 11, 24);
        final remainingMonths = HomeeyFormatters.remainingMonthsUntil(
          warrantyEnd,
        );
        final tiles = _currentTiles;

        return RefreshIndicator(
          color: hc.primary,
          onRefresh: () async {
            await context.read<ResidentDashboardCubit>().load(
              estateId: profile.estateId,
              unitCode: profile.unitCode ?? 'B-12',
            );
            if (context.mounted) {
              context.read<ResidentTicketsBloc>().add(
                const ResidentTicketsEvent.loadRequested(),
              );
              context.read<ServicesCubit>().load(
                unitCode: profile.unitCode ?? 'B-12',
              );
            }
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
            children: [
              // Location-first HomeFix-style top bar (clean, zero clutter)
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              LucideIcons.mapPin,
                              size: 15,
                              color: hc.primary,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                'Blok ${profile.unitCode ?? '-'} · ${HomeeyConstants.estateName}',
                                maxLines: 1,
                                overflow: .ellipsis,
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: hc.secondary,
                                      fontSize: 13,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Halo, ${profile.firstName}',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Material(
                    color: hc.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => widget.onSelectTab(1),
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Icon(LucideIcons.bell, color: hc.ink, size: 20),
                            if (activeTickets.isNotEmpty)
                              Positioned(
                                top: 12,
                                right: 12,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: hc.error,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Outer Rapor Rumah summary card wrapping 2x2 colorful area tiles
              RaporSummaryCard(
                rapor: rapor,
                activeReportCount: activeTickets.length,
                onTap: () => widget.onSelectTab(2),
              ),

              const SizedBox(height: 28),
              // Unified services & repairs hub: "Perlu apa hari ini?"
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Perlu apa hari ini?',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  TextButton(
                    onPressed: () => context.push('/resident/create-ticket'),
                    child: Text(
                      'Buat laporan',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: hc.primary,
                        fontSize: 13.5,
                        fontWeight: .w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Clean stroke-free segmented switcher: Populer | Jasa | Perbaikan
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: hc.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    for (final entry in const [
                      (0, 'Populer'),
                      (1, 'Jasa'),
                      (2, 'Perbaikan'),
                    ])
                      Expanded(
                        child: Material(
                          color: _needTab == entry.$1
                              ? hc.surface
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => setState(() => _needTab = entry.$1),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(minHeight: 40),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 8,
                                ),
                                child: Center(
                                  child: Text(
                                    entry.$2,
                                    maxLines: 1,
                                    overflow: .ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall
                                        ?.copyWith(
                                          fontSize: 13.5,
                                          fontWeight: _needTab == entry.$1
                                              ? .w600
                                              : .w500,
                                          color: _needTab == entry.$1
                                              ? hc.primary
                                              : hc.secondary,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Intrinsic-height 3x2 grid (never clips at 1.3x font scale)
              for (var row = 0; row < 2; row++) ...[
                if (row > 0) const SizedBox(height: 8),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: .stretch,
                    children: [
                      for (var col = 0; col < 3; col++) ...[
                        if (col > 0) const SizedBox(width: 8),
                        Expanded(
                          child: Builder(
                            builder: (context) {
                              final tile = tiles[row * 3 + col];
                              return GlassCard(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 14,
                                ),
                                onTap: () => context.push(tile.route),
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    minHeight: 68,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      HomeeyMenuIcon(
                                        type: tile.iconType,
                                        size: 36,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        tile.label,
                                        textAlign: .center,
                                        maxLines: 2,
                                        overflow: .ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: hc.ink,
                                              fontWeight: .w600,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              if (activeOrders.isNotEmpty) ...[
                const SizedBox(height: 28),
                Text(
                  'Pesanan jasa aktif',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 10),
                ...activeOrders.take(2).map((order) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: GlassCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      onTap: () =>
                          showServiceOrderDetailSheet(context, order: order),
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
                              child: HomeeyMenuIcon.forService(
                                order.serviceCode,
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
                                  '${order.serviceName} · ${order.quantity} ${order.unitLabel}',
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Pesanan ${order.orderNumber} · ${HomeeyFormatters.rupiah(order.totalPrice)}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusChip(label: order.statusLabel, tone: .ok),
                        ],
                      ),
                    ),
                  );
                }),
              ],

              if (activeTickets.isNotEmpty) ...[
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(
                      'Laporan aktif',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    TextButton(
                      onPressed: () => widget.onSelectTab(1),
                      child: Text(
                        'Lihat semua',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: hc.primary,
                          fontSize: 13.5,
                          fontWeight: .w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...activeTickets.take(2).map((t) {
                  final cat = HomeeyConstants.categoryByCode(t.category);
                  final tone = t.stage >= 4 || t.stage < 2
                      ? StatusTone.warn
                      : StatusTone.ok;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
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
                              borderRadius: BorderRadius.circular(12),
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
                                const SizedBox(height: 2),
                                Text(
                                  'Laporan ${t.ticketNumber} · ${HomeeyFormatters.dateShort(t.createdAt)}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusChip(label: t.statusLabel, tone: tone),
                        ],
                      ),
                    ),
                  );
                }),
              ],

              const SizedBox(height: 24),
              Text(
                'Perawatan & info rumah',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              _HomeListRow(
                iconType: HomeeyMenuIconType.garansi,
                title: 'Garansi rumah',
                subtitle:
                    'Sisa $remainingMonths bulan · s.d. ${HomeeyFormatters.dateShort(warrantyEnd)}',
                onTap: () => context.push('/resident/warranty'),
              ),
              _HomeListRow(
                iconType: HomeeyMenuIconType.jadwal,
                title: 'Jadwal perawatan',
                subtitle: 'Daftar persiapan musim hujan',
                onTap: () => context.push('/resident/schedule'),
              ),
              _HomeListRow(
                iconType: HomeeyMenuIconType.kawasan,
                title: 'Info & keamanan kawasan',
                subtitle: 'Pengumuman warga dan laporan kejadian sekitar',
                onTap: () => widget.onSelectTab(3),
              ),

              const SizedBox(height: 20),
              // Thumb-zone calm primary & emergency actions
              PrimaryCtaButton(
                label: 'Panggilan Darurat (SOS)',
                icon: LucideIcons.siren,
                variant: .sos,
                onPressed: () => context.push('/resident/sos'),
              ),
              if (state.errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  state.errorMessage!,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: hc.error),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _HomeListRow extends StatelessWidget {
  const _HomeListRow({
    required this.iconType,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final HomeeyMenuIconType iconType;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Material(
      color: hc.surface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: hc.surfaceContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: HomeeyMenuIcon(type: iconType, size: 30),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Icon(LucideIcons.chevronRight, size: 18, color: hc.secondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
