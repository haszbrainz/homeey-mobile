import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/services/domain/entities/service_order.dart';
import 'package:homeey_mobile/features/services/presentation/bloc/services_cubit.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:homeey_mobile/shared/presentation/widgets/whatsapp_recap_sheet.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EstateServiceOrderPage extends StatefulWidget {
  const EstateServiceOrderPage({super.key, required this.serviceCode});

  final String serviceCode;

  @override
  State<EstateServiceOrderPage> createState() => _EstateServiceOrderPageState();
}

class _EstateServiceOrderPageState extends State<EstateServiceOrderPage> {
  late final EstateServiceMeta _service;
  late ServiceOptionMeta _selectedOption;
  int _quantity = 1;
  String _selectedSlot = HomeeyConstants.serviceScheduleSlots.first;
  final _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _service = HomeeyConstants.serviceByCode(widget.serviceCode);
    _selectedOption = _service.options.first;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  int get _totalPrice => _selectedOption.price * _quantity;

  Future<void> _submit() async {
    final profile = context.read<AuthBloc>().state.profile;
    final unitCode = profile?.unitCode ?? 'B-12';
    final messenger = ScaffoldMessenger.of(context);

    final order = await context.read<ServicesCubit>().placeOrder(
      serviceCode: _service.code,
      optionCode: _selectedOption.code,
      quantity: _quantity,
      unitCode: unitCode,
      scheduleSlot: _selectedSlot,
      note: _noteController.text,
    );

    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Pesanan ${order.serviceName} diterima. Petugas segera mengantar ke Blok $unitCode.',
        ),
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final unitCode = context.select(
      (AuthBloc b) => b.state.profile?.unitCode ?? 'B-12',
    );
    final isSubmitting = context.select(
      (ServicesCubit c) => c.state.isSubmitting,
    );

    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: HomeeySubHeader(title: _service.label),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    // Service hero intro card (stroke-free)
                    GlassCard(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: hc.surface,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(
                              child: HomeeyMenuIcon.forService(
                                _service.code,
                                size: 40,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  _service.providerLabel,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  _service.shortDescription,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Antar ke Blok $unitCode · ${_service.etaLabel}',
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: hc.primary,
                                        fontWeight: .w600,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Pilih layanan',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 10),
                    ..._service.options.map((opt) {
                      final selected = _selectedOption.code == opt.code;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GlassCard(
                          backgroundColor: selected
                              ? hc.primarySoft
                              : hc.surfaceContainer,
                          padding: const EdgeInsets.all(14),
                          onTap: () => setState(() => _selectedOption = opt),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(
                                      opt.label,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            color: selected
                                                ? hc.primary
                                                : hc.ink,
                                          ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      opt.subtitle,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: .end,
                                children: [
                                  Text(
                                    HomeeyFormatters.rupiah(opt.price),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: selected ? hc.primary : hc.ink,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                  ),
                                  Text(
                                    'per ${opt.unitLabel}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelSmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 20),
                    Text(
                      'Jumlah pesanan',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    GlassCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  _selectedOption.label,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontWeight: .w600),
                                ),
                                Text(
                                  '${HomeeyFormatters.rupiah(_selectedOption.price)} per ${_selectedOption.unitLabel}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ),
                          ),
                          _QtyButton(
                            icon: LucideIcons.minus,
                            onTap: _quantity > 1
                                ? () => setState(() => _quantity--)
                                : null,
                          ),
                          SizedBox(
                            width: 40,
                            child: Text(
                              '$_quantity',
                              textAlign: .center,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                          ),
                          _QtyButton(
                            icon: LucideIcons.plus,
                            onTap: _quantity < 20
                                ? () => setState(() => _quantity++)
                                : null,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Waktu kedatangan',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: HomeeyConstants.serviceScheduleSlots.map((
                        slot,
                      ) {
                        final selected = _selectedSlot == slot;
                        return Material(
                          color: selected ? hc.primary : hc.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => setState(() => _selectedSlot = slot),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(minHeight: 44),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                child: Text(
                                  slot,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        fontSize: 13.5,
                                        fontWeight: .w600,
                                        color: selected ? hc.onPrimary : hc.ink,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Catatan untuk petugas (opsional)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _noteController,
                      maxLength: 140,
                      maxLines: 2,
                      style: Theme.of(context).textTheme.bodyLarge,
                      decoration: const InputDecoration(
                        hintText:
                            'Misalnya titip di teras depan atau hubungi saat sampai',
                        counterText: '',
                      ),
                    ),
                  ],
                ),
              ),
              // Thumb-reach total + order button
              ColoredBox(
                color: hc.surfaceContainer,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: Column(
                      mainAxisSize: .min,
                      crossAxisAlignment: .stretch,
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              'Perkiraan biaya (bayar di tempat)',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              HomeeyFormatters.rupiah(_totalPrice),
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(
                                    color: hc.primary,
                                    fontWeight: .w700,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        PrimaryCtaButton(
                          label: 'Pesan sekarang',
                          isLoading: isSubmitting,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final enabled = onTap != null;
    return Material(
      color: hc.surface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(
            icon,
            size: 18,
            color: enabled ? hc.primary : hc.secondary.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}

/// Clean 20px bottom sheet showing an existing estate service order with
/// direct WhatsApp recap, mark-as-completed, and cancel actions.
Future<void> showServiceOrderDetailSheet(
  BuildContext context, {
  required ServiceOrder order,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      final hc = ctx.hc;
      final profile = ctx.read<AuthBloc>().state.profile;
      final statusTone = order.isCompleted
          ? StatusTone.ok
          : order.isActive
          ? StatusTone.warn
          : StatusTone.info;

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: hc.surfaceContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: HomeeyMenuIcon.forService(
                        order.serviceCode,
                        size: 32,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          order.serviceName,
                          style: Theme.of(ctx).textTheme.headlineMedium,
                        ),
                        Text(
                          'Pesanan ${order.orderNumber} · Blok ${order.unitCode}',
                          style: Theme.of(ctx).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  StatusChip(label: order.statusLabel, tone: statusTone),
                ],
              ),
              const SizedBox(height: 16),
              GlassCard(
                child: Column(
                  children: [
                    _OrderInfoRow(label: 'Layanan', value: order.optionLabel),
                    const SizedBox(height: 10),
                    _OrderInfoRow(
                      label: 'Jumlah',
                      value: '${order.quantity} ${order.unitLabel}',
                    ),
                    const SizedBox(height: 10),
                    _OrderInfoRow(label: 'Jadwal', value: order.scheduleSlot),
                    const SizedBox(height: 10),
                    _OrderInfoRow(
                      label: 'Perkiraan biaya',
                      value: HomeeyFormatters.rupiah(order.totalPrice),
                    ),
                    if (order.note.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      _OrderInfoRow(label: 'Catatan', value: order.note),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (order.isActive) ...[
                PrimaryCtaButton(
                  label: 'Pesanan sudah diterima',
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    context.read<ServicesCubit>().markCompleted(order.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Pesanan ${order.serviceName} ditandai selesai.',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
              PrimaryCtaButton(
                label: 'Kirim ringkasan ke WhatsApp',
                icon: LucideIcons.messageCircle,
                variant: .outlined,
                onPressed: () {
                  Navigator.of(ctx).pop();
                  showWhatsappRecapSheet(
                    context,
                    title: 'Ringkasan ke WhatsApp',
                    subtitle:
                        'Kirim detail Pesanan ${order.orderNumber} langsung ke nomor WhatsApp Anda.',
                    message: WhatsappShareHelper.formatServiceOrderRecap(order),
                    event: 'house_recap',
                    userPhoneWa: profile?.phoneWa,
                    consentWa: profile?.consentWa ?? true,
                  );
                },
              ),
              if (order.isActive) ...[
                const SizedBox(height: 6),
                TextButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    context.read<ServicesCubit>().cancelOrder(order.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Pesanan ${order.serviceName} dibatalkan.',
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Batalkan pesanan',
                    style: Theme.of(ctx).textTheme.labelSmall?.copyWith(
                      color: hc.error,
                      fontSize: 13.5,
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
}

class _OrderInfoRow extends StatelessWidget {
  const _OrderInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: .right,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
          ),
        ),
      ],
    );
  }
}
