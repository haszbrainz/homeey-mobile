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
    this.route,
    this.tabIndex,
    this.opensAllSheet = false,
  });

  final String label;
  final HomeeyMenuIconType iconType;
  final String? route;
  final int? tabIndex;
  final bool opensAllSheet;
}

class _MenuCategoryGroup {
  const _MenuCategoryGroup({required this.title, required this.items});

  final String title;
  final List<_HomeNeedTile> items;
}

class ResidentHomePage extends StatelessWidget {
  const ResidentHomePage({super.key, required this.onSelectTab});

  final ValueChanged<int> onSelectTab;

  static const List<_HomeNeedTile> _quickMenuTiles = [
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
    _HomeNeedTile(
      label: 'Kerusakan Bangunan',
      iconType: HomeeyMenuIconType.kerusakanBangunan,
      route: '/resident/create-ticket?category=kerusakan_bangunan',
    ),
    _HomeNeedTile(
      label: 'Lainnya',
      iconType: HomeeyMenuIconType.lainnya,
      opensAllSheet: true,
    ),
  ];

  static const List<_MenuCategoryGroup> _allServiceCategories = [
    _MenuCategoryGroup(
      title: 'Layanan Harian',
      items: [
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
      ],
    ),
    _MenuCategoryGroup(
      title: 'Laporan Perbaikan',
      items: [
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
          label: 'Keluhan Lainnya',
          iconType: HomeeyMenuIconType.lainnya,
          route: '/resident/create-ticket?category=lainnya',
        ),
      ],
    ),
    _MenuCategoryGroup(
      title: 'Rumah & Kawasan',
      items: [
        _HomeNeedTile(
          label: 'Garansi Rumah',
          iconType: HomeeyMenuIconType.garansi,
          route: '/resident/warranty',
        ),
        _HomeNeedTile(
          label: 'Jadwal Perawatan',
          iconType: HomeeyMenuIconType.jadwal,
          route: '/resident/schedule',
        ),
        _HomeNeedTile(
          label: 'Info Kawasan',
          iconType: HomeeyMenuIconType.kawasan,
          tabIndex: 3,
        ),
      ],
    ),
  ];

  void _handleTileTap(BuildContext context, _HomeNeedTile tile) {
    if (tile.opensAllSheet) {
      _openAllServicesSheet(context);
      return;
    }
    if (tile.tabIndex != null) {
      onSelectTab(tile.tabIndex!);
      return;
    }
    if (tile.route != null) {
      context.push(tile.route!);
    }
  }

  void _openAllServicesSheet(BuildContext context) {
    final hc = context.hc;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.84;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetCtx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 16, 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(sheetCtx).pop(),
                      icon: Icon(LucideIcons.x, color: hc.ink, size: 22),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Semua Layanan',
                      style: Theme.of(
                        sheetCtx,
                      ).textTheme.headlineMedium?.copyWith(fontWeight: .w700),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      for (
                        var g = 0;
                        g < _allServiceCategories.length;
                        g++
                      ) ...[
                        if (g > 0) const SizedBox(height: 24),
                        Text(
                          _allServiceCategories[g].title,
                          style: Theme.of(sheetCtx).textTheme.titleMedium
                              ?.copyWith(fontSize: 17, fontWeight: .w700),
                        ),
                        const SizedBox(height: 14),
                        _CircularMenuGrid(
                          items: _allServiceCategories[g].items,
                          onTap: (tile) {
                            Navigator.of(sheetCtx).pop();
                            _handleTileTap(context, tile);
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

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
                      onTap: () => onSelectTab(1),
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
                onTap: () => onSelectTab(2),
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
              const SizedBox(height: 14),
              // 4x2 circular menu grid (exact illustrations wrapped in clean soft circles)
              _CircularMenuGrid(
                items: _quickMenuTiles,
                onTap: (tile) => _handleTileTap(context, tile),
              ),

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
                      onPressed: () => onSelectTab(1),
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
                onTap: () => onSelectTab(3),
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

class _CircularMenuGrid extends StatelessWidget {
  const _CircularMenuGrid({required this.items, required this.onTap});

  final List<_HomeNeedTile> items;
  final ValueChanged<_HomeNeedTile> onTap;

  @override
  Widget build(BuildContext context) {
    final rowCount = (items.length / 4).ceil();
    return Column(
      children: [
        for (var row = 0; row < rowCount; row++) ...[
          if (row > 0) const SizedBox(height: 18),
          Row(
            crossAxisAlignment: .start,
            children: [
              for (var col = 0; col < 4; col++) ...[
                if (col > 0) const SizedBox(width: 8),
                Expanded(
                  child: row * 4 + col < items.length
                      ? _CircularMenuTile(
                          tile: items[row * 4 + col],
                          onTap: () => onTap(items[row * 4 + col]),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _CircularMenuTile extends StatelessWidget {
  const _CircularMenuTile({required this.tile, required this.onTap});

  final _HomeNeedTile tile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final isDark = hc.mode == HomeeyThemeMode.dark;
    final circleColors = isDark
        ? const [Color(0xFF1F322E), Color(0xFF152220)]
        : const [Color(0xFFE3F4F0), Color(0xFFF6FBFA)];

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
          child: Column(
            mainAxisSize: .min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: circleColors,
                  ),
                ),
                child: Center(
                  child: HomeeyMenuIcon(type: tile.iconType, size: 34),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                tile.label,
                textAlign: .center,
                maxLines: 2,
                overflow: .ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: hc.ink,
                  fontSize: 12.5,
                  fontWeight: .w500,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
