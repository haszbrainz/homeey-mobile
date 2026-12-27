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

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onBack() {
    context.read<AuthBloc>().add(const AuthEvent.clearAuthFlows());
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/login');
    }
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    context.read<AuthBloc>().add(
      AuthEvent.passwordResetRequested(_emailController.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          context.read<AuthBloc>().add(const AuthEvent.clearAuthFlows());
        }
      },
      child: HomeeyBackground(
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
                final sentEmail = state.passwordResetEmailSent;
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - 40,
                        ),
                        child: IntrinsicHeight(
                          child: sentEmail != null
                              ? _buildEmailSentView(
                                  context,
                                  hc,
                                  state,
                                  sentEmail,
                                )
                              : _buildRequestForm(context, hc, state),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequestForm(
    BuildContext context,
    HomeeyColors hc,
    AuthState state,
  ) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          HomeeySubHeader(title: 'Lupa kata sandi', onBack: _onBack),
          const SizedBox(height: 28),
          Text(
            'Atur ulang kata sandi',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Masukkan email yang terdaftar di akun Anda. Kami akan mengirimkan tautan untuk membuat kata sandi baru.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: hc.secondary),
          ),
          const SizedBox(height: 28),
          Text(
            'Email terdaftar',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: hc.ink,
              fontSize: 13,
              fontWeight: .w600,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autocorrect: false,
            onFieldSubmitted: (_) => _onSubmit(),
            style: Theme.of(context).textTheme.bodyLarge,
            decoration: const InputDecoration(
              hintText: 'Misalnya rina@email.com',
            ),
            validator: (v) {
              final text = (v ?? '').trim();
              if (text.isEmpty || !text.contains('@') || !text.contains('.')) {
                return 'Masukkan alamat email yang valid.';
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
                  Icon(LucideIcons.circleAlert, size: 18, color: hc.error),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      state.errorMessage!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
            label: 'Kirim tautan atur ulang',
            isLoading: state.isAuthActionLoading,
            onPressed: _onSubmit,
          ),
        ],
      ),
    );
  }

  Widget _buildEmailSentView(
    BuildContext context,
    HomeeyColors hc,
    AuthState state,
    String email,
  ) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        HomeeySubHeader(title: 'Lupa kata sandi', onBack: _onBack),
        const SizedBox(height: 32),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: hc.okBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(LucideIcons.mailCheck, size: 28, color: hc.okInk),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Tautan sudah dikirim',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Kami mengirim tautan atur ulang kata sandi ke $email. Buka email di ponsel ini lalu ketuk tautannya untuk membuat kata sandi baru.',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: hc.secondary),
        ),
        const SizedBox(height: 20),
        GlassCard(
          backgroundColor: hc.surfaceContainer,
          padding: const EdgeInsets.all(16),
          child: Text(
            'Jika belum terlihat di kotak masuk dalam 1 menit, coba periksa folder spam atau promosi lalu kirim ulang tautan.',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: hc.ink),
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
                Icon(LucideIcons.circleAlert, size: 18, color: hc.error),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    state.errorMessage!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
          label: 'Kembali ke halaman masuk',
          onPressed: () {
            context.read<AuthBloc>().add(const AuthEvent.clearAuthFlows());
            context.go('/login');
          },
        ),
        const SizedBox(height: 12),
        PrimaryCtaButton(
          label: 'Kirim ulang tautan',
          variant: .outlined,
          isLoading: state.isAuthActionLoading,
          onPressed: () => context.read<AuthBloc>().add(
            AuthEvent.passwordResetRequested(email),
          ),
        ),
      ],
    );
  }
}
