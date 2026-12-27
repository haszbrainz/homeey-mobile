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

/// Dedicated form page for editing the active resident's personal details:
/// Nama lengkap, Email, Nomor HP / WhatsApp, and Status hunian.
class ResidentDetailPage extends StatefulWidget {
  const ResidentDetailPage({super.key});

  @override
  State<ResidentDetailPage> createState() => _ResidentDetailPageState();
}

class _ResidentDetailPageState extends State<ResidentDetailPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late String _residentType;

  @override
  void initState() {
    super.initState();
    final profile = context.read<AuthBloc>().state.profile;
    _nameController = TextEditingController(
      text: profile?.fullName.trim() ?? '',
    );
    _emailController = TextEditingController(
      text: profile?.residentEmail?.trim() ?? '',
    );
    _phoneController = TextEditingController(
      text: profile?.phoneWa?.trim() ?? '',
    );
    _residentType = profile?.residentType ?? 'pemilik';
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
                prev.isUpdatingProfile &&
                !curr.isUpdatingProfile &&
                curr.errorMessage == null,
            listener: (context, state) {
              final router = GoRouter.maybeOf(context);
              if (router != null && router.canPop()) {
                router.pop();
              }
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
                              const HomeeySubHeader(title: 'Detail diri'),
                              const SizedBox(height: 20),
                              Text(
                                'Data penghuni Blok $unitCode',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Perbarui nama, email, dan nomor HP aktif Anda.',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 22),
                              _FieldLabel(label: 'Nama lengkap'),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Masukkan nama lengkap',
                                ),
                                validator: (v) => (v ?? '').trim().length < 2
                                    ? 'Isi nama lengkap minimal 2 huruf.'
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              _FieldLabel(label: 'Email'),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autocorrect: false,
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Misalnya arif@email.com',
                                ),
                                validator: (v) {
                                  final t = (v ?? '').trim();
                                  if (t.isEmpty) return null;
                                  if (!t.contains('@') || !t.contains('.')) {
                                    return 'Masukkan alamat email yang valid.';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              _FieldLabel(label: 'Nomor HP / WhatsApp'),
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
                                  final digits =
                                      WhatsappShareHelper.sanitizePhone(
                                        v ?? '',
                                      );
                                  if (digits.length < 10 ||
                                      digits.length > 15) {
                                    return 'Masukkan nomor HP yang valid (10 sampai 15 angka).';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Bisa diawali 08 atau 62, formatnya disesuaikan otomatis.',
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                              const SizedBox(height: 18),
                              _FieldLabel(label: 'Status hunian'),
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
                                label: 'Simpan perubahan',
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

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});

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
