import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/features/resident/domain/entities/ticket.dart';
import 'package:homeey_mobile/features/technician/presentation/bloc/technician_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TechnicianTaskDetailPage extends StatefulWidget {
  const TechnicianTaskDetailPage({super.key, required this.ticketId});

  final String ticketId;

  @override
  State<TechnicianTaskDetailPage> createState() =>
      _TechnicianTaskDetailPageState();
}

class _TechnicianTaskDetailPageState extends State<TechnicianTaskDetailPage> {
  final _matNameCtrl = TextEditingController();
  final _matCostCtrl = TextEditingController();
  final _picker = ImagePicker();

  @override
  void dispose() {
    _matNameCtrl.dispose();
    _matCostCtrl.dispose();
    super.dispose();
  }

  Future<void> _capturePhoto(Ticket ticket, {required bool isBefore}) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              Text(
                isBefore ? 'Foto kondisi awal' : 'Foto hasil perbaikan',
                style: Theme.of(ctx).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(LucideIcons.camera, size: 20),
                title: const Text('Ambil dari kamera'),
                onTap: () => Navigator.pop(ctx, ImageSource.camera),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(LucideIcons.image, size: 20),
                title: const Text('Pilih dari galeri'),
                onTap: () => Navigator.pop(ctx, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
    if (source == null || !mounted) return;
    final file = await _picker.pickImage(
      source: source,
      maxWidth: 1280,
      imageQuality: 75,
    );
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    context.read<TechnicianBloc>().add(
      TechnicianEvent.photoCaptured(
        ticket: ticket,
        isBefore: isBefore,
        bytes: bytes,
      ),
    );
  }

  void _addMaterial(Ticket ticket) {
    final name = _matNameCtrl.text.trim();
    final amount = int.tryParse(_matCostCtrl.text.trim()) ?? 0;
    if (name.isEmpty || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi nama material/jasa dan nominal lebih dari 0.'),
        ),
      );
      return;
    }
    context.read<TechnicianBloc>().add(
      TechnicianEvent.materialAdded(
        ticket: ticket,
        itemName: name,
        amount: amount,
      ),
    );
    _matNameCtrl.clear();
    _matCostCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocBuilder<TechnicianBloc, TechnicianState>(
            builder: (context, state) {
              Ticket? ticket;
              for (final t in state.tasks) {
                if (t.id == widget.ticketId) {
                  ticket = t;
                  break;
                }
              }

              if (ticket == null) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: .min,
                      children: [
                        Text(
                          'Tugas tidak ditemukan',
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

              final t = ticket;
              final cat = HomeeyConstants.categoryByCode(t.category);
              final queuedTransition = state.hasPendingTransitionFor(t.id);
              final isStage2 = t.stage == 2;
              final isStage4 = t.stage >= 4;
              final canAct = isStage2
                  ? t.canTechnicianStart
                  : t.canTechnicianFinish;

              return Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: HomeeySubHeader(title: 'Detail tugas'),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      children: [
                        Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Text(
                              'Laporan ${t.ticketNumber} · Unit ${t.unitCode}',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(fontSize: 13, fontWeight: .w600),
                            ),
                            StatusChip(
                              label: HomeeyConstants.severityLabel(t.severity),
                              tone: StatusChip.toneForSeverity(t.severity),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${cat.label} · ${t.location}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          t.description,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Foto bukti perbaikan',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: PrimaryCtaButton(
                                label: t.hasPhotoBefore
                                    ? 'Kondisi awal ✓'
                                    : 'Foto awal',
                                icon: t.hasPhotoBefore
                                    ? LucideIcons.circleCheck
                                    : LucideIcons.camera,
                                variant: .outlined,
                                onPressed: state.isSubmitting
                                    ? null
                                    : () => _capturePhoto(t, isBefore: true),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: PrimaryCtaButton(
                                label: t.hasPhotoAfter
                                    ? 'Hasil jadi ✓'
                                    : 'Foto hasil',
                                icon: t.hasPhotoAfter
                                    ? LucideIcons.circleCheck
                                    : LucideIcons.camera,
                                variant: .outlined,
                                onPressed: (t.stage < 3 || state.isSubmitting)
                                    ? null
                                    : () => _capturePhoto(t, isBefore: false),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          t.stage < 3
                              ? 'Foto hasil bisa diambil setelah perbaikan dimulai.'
                              : 'Jika penghuni meminta cek ulang, ambil foto hasil yang baru.',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Daftar pemeriksaan',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        GlassCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Column(
                            children: [
                              CheckboxListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                value: t.checklistAtap,
                                title: Text(
                                  HomeeyConstants.inspectionChecklistLabels[0],
                                ),
                                onChanged: (v) =>
                                    context.read<TechnicianBloc>().add(
                                      TechnicianEvent.checklistChanged(
                                        ticket: t,
                                        atap: v ?? false,
                                        air: t.checklistAir,
                                        listrik: t.checklistListrik,
                                      ),
                                    ),
                              ),
                              CheckboxListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                value: t.checklistAir,
                                title: Text(
                                  HomeeyConstants.inspectionChecklistLabels[1],
                                ),
                                onChanged: (v) =>
                                    context.read<TechnicianBloc>().add(
                                      TechnicianEvent.checklistChanged(
                                        ticket: t,
                                        atap: t.checklistAtap,
                                        air: v ?? false,
                                        listrik: t.checklistListrik,
                                      ),
                                    ),
                              ),
                              CheckboxListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                value: t.checklistListrik,
                                title: Text(
                                  HomeeyConstants.inspectionChecklistLabels[2],
                                ),
                                onChanged: (v) =>
                                    context.read<TechnicianBloc>().add(
                                      TechnicianEvent.checklistChanged(
                                        ticket: t,
                                        atap: t.checklistAtap,
                                        air: t.checklistAir,
                                        listrik: v ?? false,
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Material & biaya',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        if (t.materials.isNotEmpty) ...[
                          GlassCard(
                            child: Column(
                              children: t.materials
                                  .map(
                                    (m) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 5,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: .spaceBetween,
                                        children: [
                                          Expanded(child: Text(m.itemName)),
                                          Text(
                                            HomeeyFormatters.rupiah(m.amount),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontWeight: .w600,
                                                  fontFeatures: const [
                                                    FontFeature.tabularFigures(),
                                                  ],
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: TextField(
                                controller: _matNameCtrl,
                                decoration: const InputDecoration(
                                  hintText: 'Material atau jasa',
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: TextField(
                                controller: _matCostCtrl,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: 'Nominal Rp',
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        PrimaryCtaButton(
                          label: 'Tambah biaya',
                          icon: LucideIcons.plus,
                          variant: .outlined,
                          onPressed: state.isSubmitting
                              ? null
                              : () => _addMaterial(t),
                        ),
                        const SizedBox(height: 14),
                        GlassCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                'Total biaya tercatat',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                HomeeyFormatters.rupiah(t.totalCost),
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        if (queuedTransition)
                          GlassCard(
                            backgroundColor: hc.warnBg,
                            child: Text(
                              'Tersimpan di HP. Matikan mode tanpa internet untuk mengirim.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: hc.warnInk,
                                    fontWeight: .w600,
                                  ),
                            ),
                          )
                        else if (isStage4)
                          GlassCard(
                            backgroundColor: hc.okBg,
                            child: Text(
                              'Hasil perbaikan terkirim. Menunggu persetujuan penghuni.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: hc.okInk,
                                    fontWeight: .w600,
                                  ),
                            ),
                          )
                        else ...[
                          PrimaryCtaButton(
                            label: isStage2
                                ? 'Mulai perbaikan'
                                : 'Selesai & kirim hasil',
                            isLoading: state.isSubmitting,
                            onPressed: canAct
                                ? () => context.read<TechnicianBloc>().add(
                                    isStage2
                                        ? TechnicianEvent.startWorkPressed(t)
                                        : TechnicianEvent.finishWorkPressed(t),
                                  )
                                : null,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            isStage2
                                ? 'Ambil foto kondisi awal dulu untuk mulai perbaikan.'
                                : 'Lengkapi foto hasil dan seluruh 3 daftar pemeriksaan.',
                            textAlign: .center,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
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
