import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _cancelRecovery() {
    context.read<AuthBloc>().add(const AuthEvent.logoutRequested());
    context.go('/login');
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthBloc>().add(
      AuthEvent.newPasswordSubmitted(_passwordController.text),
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
                              HomeeySubHeader(
                                title: 'Kata sandi baru',
                                onBack: _cancelRecovery,
                              ),
                              const SizedBox(height: 28),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: hc.primarySoft,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Icon(
                                    LucideIcons.keyRound,
                                    size: 26,
                                    color: hc.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Buat kata sandi baru',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Masukkan kata sandi baru yang mudah Anda ingat dan terdiri dari minimal 6 karakter.',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: hc.secondary),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'Kata sandi baru',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: hc.ink,
                                      fontSize: 13,
                                      fontWeight: .w600,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.next,
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: InputDecoration(
                                  hintText: 'Minimal 6 karakter',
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
                                validator: (v) {
                                  if (v == null || v.length < 6) {
                                    return 'Kata sandi minimal 6 karakter.';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Ulangi kata sandi baru',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: hc.ink,
                                      fontSize: 13,
                                      fontWeight: .w600,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: _confirmController,
                                obscureText: _obscureConfirm,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _onSubmit(),
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: InputDecoration(
                                  hintText: 'Ketik ulang kata sandi baru',
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(
                                      () => _obscureConfirm = !_obscureConfirm,
                                    ),
                                    icon: Icon(
                                      _obscureConfirm
                                          ? LucideIcons.eye
                                          : LucideIcons.eyeOff,
                                      size: 20,
                                      color: hc.secondary,
                                    ),
                                  ),
                                ),
                                validator: (v) {
                                  if (v != _passwordController.text) {
                                    return 'Kata sandi belum sama. Coba periksa lagi.';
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
                                label: 'Simpan kata sandi baru',
                                isLoading: state.isAuthActionLoading,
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
