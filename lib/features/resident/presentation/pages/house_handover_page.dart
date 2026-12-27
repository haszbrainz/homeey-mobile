import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Transfers a permanent unit house account to a new owner or tenant
/// while preserving 100% of the house's Rapor Rumah, repair, and warranty history.
class HouseHandoverPage extends StatefulWidget {
  const HouseHandoverPage({super.key});

  @override
  State<HouseHandoverPage> createState() => _HouseHandoverPageState();
}

class _HouseHandoverPageState extends State<HouseHandoverPage> {
  static const List<String> _reasonOptions = [
    'Jual beli rumah',
    'Ganti penyewa',
    'Serah terima keluarga',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  String _residentType = 'pemilik';
  String _selectedReason = _reasonOptions.first;
  bool _changePassword = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthBloc>().add(
      AuthEvent.houseHandoverSubmitted(
        newFullName: _nameController.text,
        newResidentType: _residentType,
        newEmail: _emailController.text,
        newPhoneWa: _phoneController.text,
        handoverNote: _selectedReason,
        newPassword: _changePassword ? _passwordController.text : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocConsumer<AuthBloc, AuthState>(
            listenWhen: (prev, curr) =>
                (!prev.handoverSuccess && curr.handoverSuccess),
            listener: (context, state) {
              if (state.handoverSuccess) {
                final router = GoRouter.maybeOf(context);
                if (router != null) {
                  if (router.canPop()) {
                    router.pop();
                  } else {
                    router.go('/resident');
                  }
                }
              }
            },
            builder: (context, state) {
              final profile = state.profile;
              final unitCode = profile?.unitCode ?? '-';
              final isLoading = state.isUpdatingProfile;

              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      const HomeeySubHeader(title: 'Serah terima rumah'),
                      const SizedBox(height: 20),
                      GlassCard(
                        backgroundColor: hc.okBg,
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          crossAxisAlignment: .start,
                          children: [
                            Icon(
                              LucideIcons.shieldCheck,
                              size: 20,
                              color: hc.okInk,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Seluruh riwayat Rapor Rumah, perbaikan, foto teknisi, dan masa garansi Blok $unitCode tetap tersimpan utuh untuk penghuni baru.',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: hc.okInk,
                                      fontWeight: .w500,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(
                        'Data penghuni baru',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Penghuni sebelumnya (${profile?.fullName ?? '-'}) akan dicatat otomatis di riwayat penghuni rumah.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 18),
                      _FormLabel(label: 'Nama lengkap penghuni baru'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        style: Theme.of(context).textTheme.bodyLarge,
                        decoration: const InputDecoration(
                          hintText: 'Misalnya Hendra Wijaya',
                        ),
                        validator: (v) => (v ?? '').trim().length < 2
                            ? 'Isi nama lengkap minimal 2 huruf.'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      _FormLabel(label: 'Status penghuni baru'),
                      const SizedBox(height: 8),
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
                                    onTap: isLoading
                                        ? null
                                        : () => setState(
                                            () => _residentType = opt.$1,
                                          ),
                                    child: SizedBox(
                                      height: 44,
                                      child: Center(
                                        child: Text(
                                          opt.$2,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge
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
                      const SizedBox(height: 16),
                      _FormLabel(label: 'Alasan serah terima'),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _reasonOptions.map((reason) {
                          final active = reason == _selectedReason;
                          return Material(
                            color: active
                                ? hc.primarySoft
                                : hc.surfaceContainer,
                            borderRadius: BorderRadius.circular(12),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: isLoading
                                  ? null
                                  : () => setState(
                                      () => _selectedReason = reason,
                                    ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                child: Text(
                                  reason,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        fontSize: 13.5,
                                        fontWeight: .w600,
                                        color: active
                                            ? hc.primary
                                            : hc.secondary,
                                      ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      _FormLabel(label: 'Email penghuni baru'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        style: Theme.of(context).textTheme.bodyLarge,
                        decoration: const InputDecoration(
                          hintText: 'Misalnya hendra@email.com',
                        ),
                        validator: (v) {
                          final t = (v ?? '').trim();
                          if (t.isEmpty ||
                              !t.contains('@') ||
                              !t.contains('.')) {
                            return 'Masukkan alamat email yang valid.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      _FormLabel(label: 'Nomor WhatsApp penghuni baru'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        textInputAction: _changePassword
                            ? TextInputAction.next
                            : TextInputAction.done,
                        style: Theme.of(context).textTheme.bodyLarge,
                        decoration: const InputDecoration(
                          hintText: 'Misalnya 081234567890',
                        ),
                        validator: (v) {
                          final d = WhatsappShareHelper.sanitizePhone(v ?? '');
                          if (d.length < 10 || d.length > 15) {
                            return 'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      GlassCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        child: SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          value: _changePassword,
                          onChanged: isLoading
                              ? null
                              : (v) => setState(() => _changePassword = v),
                          title: Text(
                            'Sekalian ganti kata sandi akun rumah',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
                          ),
                          subtitle: Text(
                            'Disarankan saat jual beli agar akses pemilik lama tertutup.',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      ),
                      if (_changePassword) ...[
                        const SizedBox(height: 14),
                        _FormLabel(label: 'Kata sandi baru'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _onSubmit(),
                          style: Theme.of(context).textTheme.bodyLarge,
                          decoration: InputDecoration(
                            hintText: 'Minimal 6 karakter',
                            suffixIcon: IconButton(
                              onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              icon: Icon(
                                _obscurePassword
                                    ? LucideIcons.eye
                                    : LucideIcons.eyeOff,
                                size: 20,
                                color: hc.secondary,
                              ),
                            ),
                          ),
                          validator: (v) {
                            if (!_changePassword) return null;
                            if (v == null || v.length < 6) {
                              return 'Kata sandi baru minimal 6 karakter.';
                            }
                            return null;
                          },
                        ),
                      ],
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        GlassCard(
                          backgroundColor: hc.errorSoft,
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: .start,
                            children: [
                              Icon(
                                LucideIcons.circleAlert,
                                size: 18,
                                color: hc.error,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  state.errorMessage!,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: hc.error,
                                        fontWeight: .w500,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 28),
                      PrimaryCtaButton(
                        label: 'Selesaikan serah terima',
                        isLoading: isLoading,
                        onPressed: _onSubmit,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FormLabel extends StatelessWidget {
  const _FormLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Text(
      label,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: hc.ink,
        fontSize: 13,
        fontWeight: .w600,
      ),
    );
  }
}
