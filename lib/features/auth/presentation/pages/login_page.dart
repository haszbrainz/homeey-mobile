import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/config/env_config.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_logo.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const Color _bgObsidian = Color(0xFF0A0F0E);
  static const Color _fieldFill = Color(0xFF161E1C);
  static const Color _inkLight = Color(0xFFF8FAFC);
  static const Color _mutedLight = Color(0xFF94A3B8);
  static const Color _accentMint = Color(0xFF5EEAD4);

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
    FocusScope.of(context).unfocus();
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
                'Akun contoh',
                style: Theme.of(ctx).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Pilih salah satu untuk langsung mengisi form masuk.',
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

  InputDecoration _darkInputDecoration({
    required String hint,
    Widget? suffixIcon,
  }) {
    const noBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide.none,
    );
    return InputDecoration(
      filled: true,
      fillColor: _fieldFill,
      hintText: hint,
      hintStyle: Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(color: _mutedLight, fontSize: 15.5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
      border: noBorder,
      enabledBorder: noBorder,
      focusedBorder: noBorder,
      errorBorder: noBorder,
      focusedErrorBorder: noBorder,
      errorStyle: Theme.of(
        context,
      ).textTheme.labelSmall?.copyWith(color: const Color(0xFFFCA5A5)),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenHeight * 0.50).clamp(280.0, 440.0);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: _bgObsidian,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: _bgObsidian,
        body: BlocConsumer<AuthBloc, AuthState>(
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

            return Stack(
              fit: StackFit.expand,
              children: [
                // Full-bleed twilight architectural housing hero image
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: heroHeight,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/branding/homeey_estate_hero.jpg',
                        fit: BoxFit.cover,
                        alignment: const Alignment(0, -0.15),
                        errorBuilder: (_, _, _) =>
                            const ColoredBox(color: Color(0xFF10241D)),
                      ),
                      // Cinematic vignette melting smoothly into the obsidian bottom
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: [0.0, 0.25, 0.65, 1.0],
                            colors: [
                              Color(0x520A0F0E),
                              Color(0x180A0F0E),
                              Color(0xB80A0F0E),
                              _bgObsidian,
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Foreground editorial login content
                SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight - 36,
                          ),
                          child: IntrinsicHeight(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: .stretch,
                                children: [
                                  const Spacer(),
                                  // Centered brand mark badge perched at the photo horizon
                                  Center(
                                    child: Container(
                                      width: 58,
                                      height: 58,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFFFFF),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Center(
                                        child: HomeeyLogoMark(size: 38),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  Text(
                                    'Masuk ke Homeey',
                                    textAlign: .center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineLarge
                                        ?.copyWith(
                                          color: _inkLight,
                                          fontSize: 28,
                                          letterSpacing: -0.5,
                                        ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Kawasan ${HomeeyConstants.estateName}',
                                    textAlign: .center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: _mutedLight),
                                  ),
                                  if (!EnvConfig.isSupabaseConfigured) ...[
                                    const SizedBox(height: 16),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF3B2A12),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        'Server belum tersambung.',
                                        textAlign: .center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: const Color(0xFFFCD34D),
                                              fontWeight: .w600,
                                            ),
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 26),
                                  TextFormField(
                                    controller: _userController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    autocorrect: false,
                                    cursorColor: _accentMint,
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(color: _inkLight),
                                    decoration: _darkInputDecoration(
                                      hint: 'Kode akun rumah atau email',
                                    ),
                                    validator: (v) =>
                                        (v == null || v.trim().isEmpty)
                                        ? 'Isi kode akun terlebih dahulu.'
                                        : null,
                                  ),
                                  const SizedBox(height: 12),
                                  TextFormField(
                                    controller: _passController,
                                    obscureText: _obscurePassword,
                                    textInputAction: TextInputAction.done,
                                    onFieldSubmitted: (_) => _onSubmit(),
                                    cursorColor: _accentMint,
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(color: _inkLight),
                                    decoration: _darkInputDecoration(
                                      hint: 'Kata sandi',
                                      suffixIcon: IconButton(
                                        onPressed: () => setState(
                                          () => _obscurePassword =
                                              !_obscurePassword,
                                        ),
                                        icon: Icon(
                                          _obscurePassword
                                              ? LucideIcons.eye
                                              : LucideIcons.eyeOff,
                                          size: 20,
                                          color: _mutedLight,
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
                                        foregroundColor: _accentMint,
                                        minimumSize: const Size(48, 40),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                        ),
                                      ),
                                      child: Text(
                                        'Lupa kata sandi?',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: _accentMint,
                                              fontSize: 13,
                                              fontWeight: .w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                  if (state.errorMessage != null) ...[
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF3B1515),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        crossAxisAlignment: .start,
                                        children: [
                                          const Icon(
                                            LucideIcons.circleAlert,
                                            size: 18,
                                            color: Color(0xFFFCA5A5),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              state.errorMessage!,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: const Color(
                                                      0xFFFCA5A5,
                                                    ),
                                                    fontWeight: .w500,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 14),
                                  // High-contrast crisp primary CTA matching the reference
                                  SizedBox(
                                    height: 54,
                                    child: FilledButton(
                                      onPressed: (isLoading || isLocked)
                                          ? null
                                          : _onSubmit,
                                      style: FilledButton.styleFrom(
                                        backgroundColor: _inkLight,
                                        foregroundColor: _bgObsidian,
                                        disabledBackgroundColor: _inkLight
                                            .withValues(alpha: 0.55),
                                        disabledForegroundColor: _bgObsidian,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                      ),
                                      child: isLoading
                                          ? const SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2.2,
                                                color: _bgObsidian,
                                              ),
                                            )
                                          : Row(
                                              mainAxisAlignment: .center,
                                              mainAxisSize: .min,
                                              children: [
                                                Text(
                                                  isLocked
                                                      ? 'Terkunci 30 detik'
                                                      : 'Masuk',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge
                                                      ?.copyWith(
                                                        color: _bgObsidian,
                                                        fontWeight: .w700,
                                                      ),
                                                ),
                                                if (!isLocked) ...[
                                                  const SizedBox(width: 6),
                                                  const Icon(
                                                    LucideIcons.chevronRight,
                                                    size: 18,
                                                    color: _bgObsidian,
                                                  ),
                                                ],
                                              ],
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Center(
                                    child: TextButton(
                                      onPressed: isLoading
                                          ? null
                                          : _openDemoAccountsSheet,
                                      style: TextButton.styleFrom(
                                        foregroundColor: _mutedLight,
                                        minimumSize: const Size(48, 44),
                                      ),
                                      child: Text(
                                        'Coba akun contoh',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: _mutedLight,
                                              fontSize: 13.5,
                                              fontWeight: .w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
