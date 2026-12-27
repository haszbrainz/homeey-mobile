import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/di/injection.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/create_ticket_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_menu_icon.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class CreateTicketWizardPage extends StatelessWidget {
  const CreateTicketWizardPage({super.key, this.initialCategory});

  final String? initialCategory;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = sl<CreateTicketCubit>();
        if (initialCategory != null && initialCategory!.isNotEmpty) {
          cubit.selectCategory(initialCategory!);
        }
        return cubit;
      },
      child: const _CreateTicketWizardView(),
    );
  }
}

class _CreateTicketWizardView extends StatefulWidget {
  const _CreateTicketWizardView();

  @override
  State<_CreateTicketWizardView> createState() =>
      _CreateTicketWizardViewState();
}

class _CreateTicketWizardViewState extends State<_CreateTicketWizardView> {
  final _descController = TextEditingController();
  final _picker = ImagePicker();

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final file = await _picker.pickImage(
      source: source,
      maxWidth: 1280,
      imageQuality: 75,
    );
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    final parts = file.name.split('.');
    final ext = parts.length > 1 ? parts.last.toLowerCase() : 'jpg';
    context.read<CreateTicketCubit>().setPhoto(bytes, ext: ext);
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocConsumer<CreateTicketCubit, CreateTicketState>(
            listener: (context, state) {
              if (state.createdTicket != null) {
                final ticket = state.createdTicket!;
                context.read<ResidentTicketsBloc>().add(
                  ResidentTicketsEvent.ticketCreated(ticket),
                );
                final profile = context.read<AuthBloc>().state.profile;
                if (profile != null) {
                  context.read<ResidentDashboardCubit>().load(
                    estateId: profile.estateId,
                    unitCode: profile.unitCode ?? 'B-12',
                  );
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Laporan terkirim. Pengelola akan menanggapi maksimal 24 jam.',
                    ),
                  ),
                );
                context.pushReplacement('/resident/ticket/${ticket.id}');
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Column(
                      children: [
                        const HomeeySubHeader(title: 'Buat laporan'),
                        const SizedBox(height: 14),
                        _StepBar(currentStep: state.step),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      children: [
                        if (state.errorMessage != null) ...[
                          GlassCard(
                            backgroundColor: hc.errorSoft,
                            padding: const EdgeInsets.all(12),
                            child: Text(
                              state.errorMessage!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: hc.error,
                                    fontWeight: .w600,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (state.step == 1) _buildStep1(context, state),
                        if (state.step == 2) _buildStep2(context, state),
                        if (state.step == 3) _buildStep3(context, state),
                      ],
                    ),
                  ),
                  // Thumb-reach anchored bottom bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: _buildBottomAction(context, state),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBottomAction(BuildContext context, CreateTicketState state) {
    if (state.step == 1) {
      return PrimaryCtaButton(
        label: 'Lanjutkan',
        onPressed: state.isStep1Valid
            ? () => context.read<CreateTicketCubit>().nextStep()
            : null,
      );
    }
    if (state.step == 2) {
      return Row(
        children: [
          Expanded(
            child: PrimaryCtaButton(
              label: 'Kembali',
              variant: .outlined,
              onPressed: () => context.read<CreateTicketCubit>().prevStep(),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: PrimaryCtaButton(
              label: state.photoBytes != null ? 'Lanjutkan' : 'Lewati foto',
              onPressed: () => context.read<CreateTicketCubit>().nextStep(),
            ),
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: PrimaryCtaButton(
            label: 'Kembali',
            variant: .outlined,
            onPressed: state.isSubmitting
                ? null
                : () => context.read<CreateTicketCubit>().prevStep(),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: PrimaryCtaButton(
            label: 'Kirim laporan',
            isLoading: state.isSubmitting,
            onPressed: () => context.read<CreateTicketCubit>().submit(),
          ),
        ),
      ],
    );
  }

  Widget _buildStep1(BuildContext context, CreateTicketState state) {
    final hc = context.hc;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Pilih kategori masalah',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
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
                        final cat =
                            HomeeyConstants.ticketCategories[row * 3 + col];
                        final selected = state.category == cat.code;
                        return GlassCard(
                          backgroundColor: selected
                              ? hc.primarySoft
                              : hc.surfaceContainer,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 14,
                          ),
                          onTap: () => context
                              .read<CreateTicketCubit>()
                              .selectCategory(cat.code),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(minHeight: 68),
                            child: Stack(
                              children: [
                                if (selected)
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Icon(
                                      LucideIcons.circleCheck,
                                      size: 16,
                                      color: hc.primary,
                                    ),
                                  ),
                                Center(
                                  child: Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      HomeeyMenuIcon.forCategory(
                                        cat.code,
                                        size: 34,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        cat.label,
                                        textAlign: .center,
                                        maxLines: 2,
                                        overflow: .ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: selected
                                                  ? hc.primary
                                                  : hc.ink,
                                              fontWeight: .w600,
                                            ),
                                      ),
                                    ],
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
        const SizedBox(height: 24),
        Text(
          'Ceritakan masalahnya',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descController,
          maxLength: 200,
          maxLines: 3,
          style: Theme.of(context).textTheme.bodyLarge,
          onChanged: (v) => context.read<CreateTicketCubit>().setDescription(v),
          decoration: const InputDecoration(
            hintText:
                'Misalnya plafon dapur menetes saat hujan (minimal 5 huruf)',
            counterText: '',
          ),
        ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            '${state.description.length}/200',
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
        const SizedBox(height: 16),
        Text('Lokasi di rumah', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: state.location,
          dropdownColor: hc.surface,
          items: HomeeyConstants.ticketLocations
              .map((loc) => DropdownMenuItem(value: loc, child: Text(loc)))
              .toList(),
          onChanged: (v) {
            if (v != null) context.read<CreateTicketCubit>().setLocation(v);
          },
        ),
      ],
    );
  }

  Widget _buildStep2(BuildContext context, CreateTicketState state) {
    final hc = context.hc;
    final Uint8List? photoBytes = state.photoBytes;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Tambahkan foto kondisi',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Opsional. Foto membantu teknisi menyiapkan alat sebelum datang ke unit Anda.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        GlassCard(
          padding: EdgeInsets.zero,
          child: SizedBox(
            width: double.infinity,
            height: 220,
            child: photoBytes != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(photoBytes, fit: BoxFit.cover),
                  )
                : Column(
                    mainAxisAlignment: .center,
                    children: [
                      Icon(LucideIcons.camera, size: 32, color: hc.secondary),
                      const SizedBox(height: 8),
                      Text(
                        'Belum ada foto dipilih',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: PrimaryCtaButton(
                label: 'Kamera',
                icon: LucideIcons.camera,
                variant: .outlined,
                onPressed: () => _pickPhoto(ImageSource.camera),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: PrimaryCtaButton(
                label: 'Galeri',
                icon: LucideIcons.image,
                variant: .outlined,
                onPressed: () => _pickPhoto(ImageSource.gallery),
              ),
            ),
          ],
        ),
        if (photoBytes != null) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => context.read<CreateTicketCubit>().setPhoto(null),
              child: Text(
                'Hapus foto',
                style: TextStyle(color: hc.error, fontWeight: .w600),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStep3(BuildContext context, CreateTicketState state) {
    final cat = HomeeyConstants.categoryByCode(state.category ?? 'lainnya');
    final area = HomeeyConstants.deriveHouseArea(cat.code, state.location);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Periksa laporan',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Pastikan detail keluhan sudah sesuai sebelum dikirim.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        GlassCard(
          child: Column(
            children: [
              _SummaryRow(label: 'Kategori', value: cat.label),
              const SizedBox(height: 12),
              _SummaryRow(label: 'Lokasi', value: state.location),
              const SizedBox(height: 12),
              _SummaryRow(
                label: 'Bagian rumah',
                value: area[0].toUpperCase() + area.substring(1),
              ),
              const SizedBox(height: 12),
              _SummaryRow(label: 'Keterangan', value: state.description.trim()),
              const SizedBox(height: 12),
              _SummaryRow(
                label: 'Foto',
                value: state.photoBytes != null ? 'Terlampir' : 'Tanpa foto',
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Tingkat penanganan',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  StatusChip(
                    label: HomeeyConstants.severityLabel(cat.defaultSeverity),
                    tone: StatusChip.toneForSeverity(cat.defaultSeverity),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Pengelola dapat menyesuaikan prioritasnya. Laporan ditanggapi maksimal 24 jam.',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}

class _StepBar extends StatelessWidget {
  const _StepBar({required this.currentStep});

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    const labels = ['1. Detail', '2. Foto', '3. Kirim'];
    return Column(
      children: [
        Row(
          children: List.generate(3, (i) {
            final active = currentStep >= i + 1;
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
                decoration: BoxDecoration(
                  color: active ? hc.primary : hc.surfaceContainer,
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: List.generate(3, (i) {
            final active = currentStep == i + 1;
            return Text(
              labels[i],
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: active ? hc.primary : hc.secondary,
                fontWeight: active ? .w600 : .w500,
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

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
