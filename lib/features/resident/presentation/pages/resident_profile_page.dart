import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/formatters.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/domain/entities/unit_occupant_record.dart';
import 'package:homeey_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/resident/domain/entities/rapor_rumah.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_dashboard_cubit.dart';
import 'package:homeey_mobile/features/resident/presentation/bloc/resident_tickets_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:homeey_mobile/shared/presentation/widgets/theme_switcher.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResidentProfilePage extends StatelessWidget {
  const ResidentProfilePage({super.key});

  Future<void> _openEditResidentSheet(
    BuildContext context, {
    required UserProfile profile,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EditResidentProfileSheet(
        profile: profile,
        onSaved: (name, type, email, phone) => context.read<AuthBloc>().add(
          AuthEvent.residentProfileUpdated(
            fullName: name,
            residentType: type,
            residentEmail: email,
            phoneWa: phone,
          ),
        ),
      ),
    );
  }

  Future<void> _openWhatsappPhoneSheet(
    BuildContext context, {
    String? currentPhone,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _WhatsappPhoneSheet(
        initialPhone: currentPhone ?? '',
        onSaved: (raw) =>
            context.read<AuthBloc>().add(AuthEvent.whatsappPhoneUpdated(raw)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          prev.feedbackMessage != curr.feedbackMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.feedbackMessage ?? state.errorMessage;
        if (msg != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(msg)));
          context.read<AuthBloc>().add(const AuthEvent.clearFeedback());
        }
      },
      builder: (context, state) {
        final profile = state.profile;
        if (profile == null) return const SizedBox.shrink();

        final phone = profile.phoneWa?.trim() ?? '';
        final hasPhone = phone.isNotEmpty;
        final email = profile.residentEmail?.trim() ?? '';
        final history = state.occupantHistory;

        // Read live unit statistics safely (also works if cubits aren't provided in isolated widget tests)
        final dashboardState = _maybeWatch<ResidentDashboardCubit>(
          context,
        )?.state;
        final ticketsState = _maybeWatch<ResidentTicketsBloc>(context)?.state;
        final rapor =
            dashboardState?.data?.rapor ??
            RaporRumah.perfect(profile.unitCode ?? '');
        final totalReports = ticketsState?.tickets.length ?? 0;
        final completedReports =
            ticketsState?.tickets.where((t) => t.isCompleted).length ?? 0;
        final warrantyEnd =
            dashboardState?.data?.unitInfo.warrantyEndDate ??
            DateTime(2027, 11, 24);
        final remainingMonths = HomeeyFormatters.remainingMonthsUntil(
          warrantyEnd,
        );

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
          children: [
            Text('Profil', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            GlassCard(
              onTap: state.isUpdatingProfile
                  ? null
                  : () => _openEditResidentSheet(context, profile: profile),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: hc.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(LucideIcons.user, size: 22, color: hc.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          profile.fullName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${profile.residentTypeLabel} · Blok ${profile.unitCode ?? '-'}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (email.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            email,
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusChip(
                    label: state.isUpdatingProfile ? 'Menyimpan...' : 'Ubah',
                    tone: .ok,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Nomor WhatsApp',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            GlassCard(
              onTap: state.isUpdatingPhone
                  ? null
                  : () => _openWhatsappPhoneSheet(
                      context,
                      currentPhone: hasPhone ? phone : null,
                    ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: hc.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      LucideIcons.messageCircle,
                      size: 20,
                      color: hc.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          hasPhone ? '+$phone' : 'Belum diatur',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          hasPhone
                              ? 'Nomor tujuan notifikasi & kabar otomatis'
                              : 'Tambahkan nomor untuk menerima kabar lewat WA',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusChip(
                    label: state.isUpdatingPhone
                        ? 'Menyimpan...'
                        : (hasPhone ? 'Ubah' : 'Atur'),
                    tone: .ok,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Statistik & riwayat rumah',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Row(
                    crossAxisAlignment: .start,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: hc.surface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          LucideIcons.house,
                          size: 19,
                          color: hc.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Rekam jejak Blok ${profile.unitCode ?? '-'}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Semua skor Rapor Rumah, perbaikan, dan garansi tercatat permanen di unit ini dari awal hingga sekarang.',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _StatPill(
                          value: '${rapor.total}/100',
                          label: 'Rapor rumah',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StatPill(
                          value: '$completedReports/$totalReports',
                          label: 'Perbaikan beres',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StatPill(
                          value: '$remainingMonths bln',
                          label: 'Sisa garansi',
                        ),
                      ),
                    ],
                  ),
                  if (history.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Riwayat penghuni',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: hc.ink,
                        fontSize: 13,
                        fontWeight: .w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (var i = 0; i < history.length; i++) ...[
                      if (i > 0) const SizedBox(height: 8),
                      _OccupantHistoryTile(record: history[i]),
                    ],
                  ],
                  const SizedBox(height: 12),
                  Text(
                    'Jika rumah berpindah tangan, pengelola kawasan yang akan mengatur ulang akses akun rumah ini untuk penghuni baru.',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Tampilan', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 10),
            const ThemeSwitcher(),
            const SizedBox(height: 24),
            Text(
              'Privasi & notifikasi',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(
                children: [
                  _ConsentTile(
                    title: 'Gunakan sensor kondisi rumah',
                    subtitle:
                        'Jika dimatikan, perawatan tetap berjalan dari laporan dan kunjungan rutin.',
                    value: profile.consentSensor,
                    onChanged: state.isUpdatingPrivacy
                        ? null
                        : (v) => context.read<AuthBloc>().add(
                            AuthEvent.privacyUpdated(
                              consentSensor: v,
                              consentDeveloperTech:
                                  profile.consentDeveloperTech,
                              consentWa: profile.consentWa,
                            ),
                          ),
                  ),
                  _ConsentTile(
                    title: 'Bagikan catatan perbaikan ke developer',
                    subtitle:
                        'Hanya ringkasan kondisi rumah, tanpa nomor atau data pribadi Anda.',
                    value: profile.consentDeveloperTech,
                    onChanged: state.isUpdatingPrivacy
                        ? null
                        : (v) => context.read<AuthBloc>().add(
                            AuthEvent.privacyUpdated(
                              consentSensor: profile.consentSensor,
                              consentDeveloperTech: v,
                              consentWa: profile.consentWa,
                            ),
                          ),
                  ),
                  _ConsentTile(
                    title: 'Kabar lewat WhatsApp',
                    subtitle: hasPhone
                        ? 'Dikirim ke +$phone untuk info laporan dan pengingat perawatan.'
                        : 'Atur nomor WhatsApp di atas agar kabar otomatis bisa dikirim.',
                    value: profile.consentWa,
                    onChanged: state.isUpdatingPrivacy
                        ? null
                        : (v) => context.read<AuthBloc>().add(
                            AuthEvent.privacyUpdated(
                              consentSensor: profile.consentSensor,
                              consentDeveloperTech:
                                  profile.consentDeveloperTech,
                              consentWa: v,
                            ),
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryCtaButton(
              label: 'Keluar dari akun',
              variant: .outlined,
              onPressed: () => context.read<AuthBloc>().add(
                const AuthEvent.logoutRequested(),
              ),
            ),
          ],
        );
      },
    );
  }

  static T? _maybeWatch<T extends StateStreamableSource<Object?>>(
    BuildContext context,
  ) {
    try {
      return context.watch<T>();
    } catch (_) {
      return null;
    }
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: hc.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: .ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: hc.primary,
              fontWeight: .w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: .ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

class _OccupantHistoryTile extends StatelessWidget {
  const _OccupantHistoryTile({required this.record});

  final UnitOccupantRecord record;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final startLabel = HomeeyFormatters.dateShort(record.startedAt);
    final periodLabel = record.isCurrent
        ? 'Sejak $startLabel'
        : '$startLabel sampai ${HomeeyFormatters.dateShort(record.endedAt!)}';
    final note = record.handoverNote.trim();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: hc.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: record.isCurrent ? hc.primary : hc.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  record.occupantName,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 2),
                Text(
                  '${record.residentTypeLabel} · $periodLabel',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                if (note.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    note,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: hc.secondary),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          StatusChip(
            label: record.isCurrent ? 'Aktif' : 'Sebelumnya',
            tone: record.isCurrent ? .ok : .info,
          ),
        ],
      ),
    );
  }
}

class _ConsentTile extends StatelessWidget {
  const _ConsentTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      value: value,
      onChanged: onChanged,
      title: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
      ),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.labelSmall),
    );
  }
}

class _EditResidentProfileSheet extends StatefulWidget {
  const _EditResidentProfileSheet({
    required this.profile,
    required this.onSaved,
  });

  final UserProfile profile;
  final void Function(String name, String type, String email, String phone)
  onSaved;

  @override
  State<_EditResidentProfileSheet> createState() =>
      _EditResidentProfileSheetState();
}

class _EditResidentProfileSheetState extends State<_EditResidentProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late String _residentType;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.fullName);
    _emailController = TextEditingController(
      text: widget.profile.residentEmail ?? '',
    );
    _phoneController = TextEditingController(
      text: widget.profile.phoneWa ?? '',
    );
    _residentType = widget.profile.residentType;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    Navigator.of(context).pop();
    widget.onSaved(name, _residentType, email, phone);
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Text(
                'Ubah data penghuni',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Perbarui data penghuni aktif untuk Blok ${widget.profile.unitCode ?? '-'}.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                style: Theme.of(context).textTheme.bodyLarge,
                decoration: const InputDecoration(hintText: 'Nama lengkap'),
                validator: (v) => (v ?? '').trim().length < 2
                    ? 'Isi nama lengkap minimal 2 huruf.'
                    : null,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: hc.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    for (final opt in const [
                      ('pemilik', 'Pemilik'),
                      ('penyewa', 'Penyewa'),
                    ])
                      Expanded(
                        child: Material(
                          color: _residentType == opt.$1
                              ? hc.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => setState(() => _residentType = opt.$1),
                            child: SizedBox(
                              height: 44,
                              child: Center(
                                child: Text(
                                  opt.$2,
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(
                                        fontSize: 14,
                                        color: _residentType == opt.$1
                                            ? hc.onPrimary
                                            : hc.secondary,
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
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                style: Theme.of(context).textTheme.bodyLarge,
                decoration: const InputDecoration(
                  hintText: 'Email aktif penghuni',
                ),
                validator: (v) {
                  final t = (v ?? '').trim();
                  if (t.isEmpty || !t.contains('@') || !t.contains('.')) {
                    return 'Masukkan alamat email yang valid.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                style: Theme.of(context).textTheme.bodyLarge,
                decoration: const InputDecoration(
                  hintText: 'Nomor WhatsApp (misalnya 081234567890)',
                ),
                validator: (v) {
                  final d = WhatsappShareHelper.sanitizePhone(v ?? '');
                  if (d.length < 10 || d.length > 15) {
                    return 'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              PrimaryCtaButton(label: 'Simpan perubahan', onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}

class _WhatsappPhoneSheet extends StatefulWidget {
  const _WhatsappPhoneSheet({
    required this.initialPhone,
    required this.onSaved,
  });

  final String initialPhone;
  final ValueChanged<String> onSaved;

  @override
  State<_WhatsappPhoneSheet> createState() => _WhatsappPhoneSheetState();
}

class _WhatsappPhoneSheetState extends State<_WhatsappPhoneSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialPhone);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final raw = _controller.text.trim();
    Navigator.of(context).pop();
    widget.onSaved(raw);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Text(
                'Nomor WhatsApp',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Masukkan nomor WhatsApp aktif Anda untuk menerima perkembangan laporan dan pengingat perawatan.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _controller,
                keyboardType: TextInputType.phone,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                style: Theme.of(context).textTheme.bodyLarge,
                decoration: const InputDecoration(
                  hintText: 'Misalnya 081234567890',
                ),
                validator: (value) {
                  final digits = WhatsappShareHelper.sanitizePhone(value ?? '');
                  if (digits.length < 10 || digits.length > 15) {
                    return 'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              Text(
                'Bisa diawali 08 atau 62, formatnya disesuaikan otomatis.',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 16),
              PrimaryCtaButton(label: 'Simpan nomor', onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
