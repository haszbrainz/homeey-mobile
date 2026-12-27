import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/config/env_config.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_logo.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _userController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthBloc>().add(
      AuthEvent.loginSubmitted(
        identifier: _userController.text,
        password: _passController.text,
      ),
    );
  }

  void _openDemoAccountsSheet() {
    final hc = context.hc;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              Text(
                'Coba akun contoh',
                style: Theme.of(ctx).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Ketuk salah satu akun di bawah untuk langsung mengisi kolom masuk.',
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              ...HomeeyConstants.mobileDemoAccounts.map(
                (acc) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Material(
                    color: hc.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        _userController.text = acc.username;
                        _passController.text = acc.password;
                        Navigator.pop(ctx);
                      },
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 56),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  mainAxisAlignment: .center,
                                  children: [
                                    Text(
                                      acc.displayName,
                                      style: Theme.of(ctx).textTheme.labelLarge
                                          ?.copyWith(fontSize: 15),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${acc.username}'
                                      '${acc.unitCode != null ? ' · Blok ${acc.unitCode}' : ''}',
                                      style: Theme.of(ctx).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              StatusChip(label: acc.roleLabel, tone: .ok),
                            ],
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
              final isLoading = state.status == AuthStatus.loading;
              final isLocked = state.lockRemainingSeconds > 0;

              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 48,
                      ),
                      child: IntrinsicHeight(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: .stretch,
                            children: [
                              const HomeeyLogo(size: 30, showSubtitle: true),
                              const SizedBox(height: 32),
                              Text(
                                'Masuk ke akun Anda',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Kelola perawatan rumah, tugas lapangan, dan keamanan kawasan ${HomeeyConstants.estateName}.',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: hc.secondary),
                              ),
                              if (!EnvConfig.isSupabaseConfigured) ...[
                                const SizedBox(height: 16),
                                GlassCard(
                                  backgroundColor: hc.warnBg,
                                  child: Text(
                                    'Aplikasi belum terhubung ke server. Silakan hubungi pengelola.',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: hc.warnInk,
                                          fontWeight: .w600,
                                        ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 28),
                              Text(
                                'Kode akun rumah atau email',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: hc.ink,
                                      fontSize: 13,
                                      fontWeight: .w600,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _userController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autocorrect: false,
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Misalnya arif atau rumah_a01',
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                    ? 'Isi kode akun rumah terlebih dahulu.'
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Kata sandi',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: hc.ink,
                                      fontSize: 13,
                                      fontWeight: .w600,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _passController,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _onSubmit(),
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: InputDecoration(
                                  hintText: 'Masukkan kata sandi',
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () =>
                                          _obscurePassword = !_obscurePassword,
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
                                validator: (v) => (v == null || v.isEmpty)
                                    ? 'Isi kata sandi terlebih dahulu.'
                                    : null,
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          context.read<AuthBloc>().add(
                                            const AuthEvent.clearAuthFlows(),
                                          );
                                          context.push('/forgot-password');
                                        },
                                  style: TextButton.styleFrom(
                                    foregroundColor: hc.primary,
                                    minimumSize: const Size(48, 44),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                  ),
                                  child: Text(
                                    'Lupa kata sandi?',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          color: hc.primary,
                                          fontSize: 14,
                                        ),
                                  ),
                                ),
                              ),
                              if (state.errorMessage != null) ...[
                                const SizedBox(height: 14),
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
                                label: isLocked
                                    ? 'Terkunci selama 30 detik'
                                    : 'Masuk',
                                isLoading: isLoading,
                                onPressed: isLocked ? null : _onSubmit,
                              ),
                              const SizedBox(height: 12),
                              PrimaryCtaButton(
                                label: 'Coba akun contoh',
                                variant: .outlined,
                                onPressed: isLoading
                                    ? null
                                    : _openDemoAccountsSheet,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Setiap rumah memiliki satu akun permanen dari pengelola agar seluruh riwayat perawatan tetap utuh meski berganti penghuni.',
                                textAlign: .center,
                                style: Theme.of(context).textTheme.labelSmall,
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
