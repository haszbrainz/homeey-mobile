import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/utils/whatsapp_share_helper.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// First-time onboarding screen for a vacant permanent house account
/// whose resident details have not yet been filled.
class CompleteResidentProfilePage extends StatefulWidget {
  const CompleteResidentProfilePage({super.key});

  @override
  State<CompleteResidentProfilePage> createState() =>
      _CompleteResidentProfilePageState();
}

class _CompleteResidentProfilePageState
    extends State<CompleteResidentProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String _residentType = 'pemilik';

  @override
  void initState() {
    super.initState();
    final profile = context.read<AuthBloc>().state.profile;
    if (profile != null) {
      if (profile.fullName.trim().isNotEmpty) {
        _nameController.text = profile.fullName.trim();
      }
      if ((profile.residentEmail ?? '').trim().isNotEmpty) {
        _emailController.text = profile.residentEmail!.trim();
      }
      if ((profile.phoneWa ?? '').trim().isNotEmpty) {
        _phoneController.text = profile.phoneWa!.trim();
      }
      _residentType = profile.residentType;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthBloc>().add(
      AuthEvent.residentProfileUpdated(
        fullName: _nameController.text,
        residentType: _residentType,
        residentEmail: _emailController.text,
        phoneWa: _phoneController.text,
        isInitialOnboarding: true,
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
                prev.feedbackMessage != curr.feedbackMessage &&
                curr.feedbackMessage != null,
            listener: (context, state) {
              final msg = state.feedbackMessage;
              if (msg == null) return;
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(msg)));
              context.read<AuthBloc>().add(const AuthEvent.clearFeedback());
            },
            builder: (context, state) {
              final profile = state.profile;
              final unitCode = profile?.unitCode ?? '-';
              final isLoading = state.isUpdatingProfile;

              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 40,
                      ),
                      child: IntrinsicHeight(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: .stretch,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: hc.primarySoft,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisSize: .min,
                                      children: [
                                        Icon(
                                          LucideIcons.house,
                                          size: 16,
                                          color: hc.primary,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'Akun Blok $unitCode',
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge
                                              ?.copyWith(
                                                color: hc.primary,
                                                fontSize: 13.5,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: isLoading
                                        ? null
                                        : () => context.read<AuthBloc>().add(
                                            const AuthEvent.logoutRequested(),
                                          ),
                                    style: TextButton.styleFrom(
                                      foregroundColor: hc.secondary,
                                      minimumSize: const Size(48, 48),
                                    ),
                                    child: Text(
                                      'Keluar',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            color: hc.secondary,
                                            fontSize: 14,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Lengkapi data penghuni',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Akun rumah Blok $unitCode di ${HomeeyConstants.estateName} masih kosong. Isi data penghuni aktif agar riwayat perawatan dan garansi rumah terus tercatat.',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: hc.secondary),
                              ),
                              const SizedBox(height: 24),
                              _LabelText(
                                text: 'Nama lengkap penghuni',
                                color: hc.ink,
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Misalnya Rina Kusuma',
                                ),
                                validator: (v) => (v ?? '').trim().length < 2
                                    ? 'Isi nama lengkap minimal 2 huruf.'
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              _LabelText(text: 'Status hunian', color: hc.ink),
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
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          clipBehavior: Clip.antiAlias,
                                          child: InkWell(
                                            onTap: isLoading
                                                ? null
                                                : () => setState(
                                                    () =>
                                                        _residentType = opt.$1,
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
                                                        color:
                                                            _residentType ==
                                                                opt.$1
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
                              _LabelText(text: 'Email aktif', color: hc.ink),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autocorrect: false,
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Misalnya rina@email.com',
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
                              _LabelText(text: 'Nomor WhatsApp', color: hc.ink),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _onSubmit(),
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Misalnya 081234567890',
                                ),
                                validator: (v) {
                                  final d = WhatsappShareHelper.sanitizePhone(
                                    v ?? '',
                                  );
                                  if (d.length < 10 || d.length > 15) {
                                    return 'Masukkan nomor WhatsApp yang valid (10 sampai 15 angka).';
                                  }
                                  return null;
                                },
                              ),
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
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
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
                              const Spacer(),
                              const SizedBox(height: 28),
                              PrimaryCtaButton(
                                label: 'Simpan dan mulai gunakan',
                                isLoading: isLoading,
                                onPressed: _onSubmit,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LabelText extends StatelessWidget {
  const _LabelText({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: color,
        fontSize: 13,
        fontWeight: .w600,
      ),
    );
  }
}
