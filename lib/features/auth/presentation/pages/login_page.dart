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
  static const HomeeyColors _light = HomeeyColors.light;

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

  void _openDemoAccountsSheet(ThemeData lightTheme) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _light.surface,
      builder: (ctx) => Theme(
        data: lightTheme,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .start,
              children: [
                Text('Akun contoh', style: lightTheme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Pilih salah satu untuk langsung mengisi form masuk.',
                  style: lightTheme.textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                ...HomeeyConstants.mobileDemoAccounts.map(
                  (acc) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Material(
                      color: _light.surfaceContainer,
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
                                        style: lightTheme.textTheme.labelLarge
                                            ?.copyWith(fontSize: 15),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${acc.username}'
                                        '${acc.unitCode != null ? ' · Blok ${acc.unitCode}' : ''}',
                                        style: lightTheme.textTheme.bodySmall,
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
      ),
    );
  }

  InputDecoration _lightInputDecoration(
    ThemeData lightTheme, {
    required String hint,
    Widget? suffixIcon,
  }) {
    const noBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide.none,
    );
    return InputDecoration(
      filled: true,
      fillColor: _light.surfaceContainer,
      hintText: hint,
      hintStyle: lightTheme.textTheme.bodyMedium?.copyWith(
        color: _light.secondary.withValues(alpha: 0.72),
        fontSize: 15.5,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
      border: noBorder,
      enabledBorder: noBorder,
      focusedBorder: noBorder,
      errorBorder: noBorder,
      focusedErrorBorder: noBorder,
      errorStyle: lightTheme.textTheme.labelSmall?.copyWith(
        color: _light.error,
      ),
      suffixIcon: suffixIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final lightTheme = HomeeyTheme.build(HomeeyThemeMode.light);
    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenHeight * 0.49).clamp(270.0, 430.0);

    return Theme(
      data: lightTheme,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: Color(0xFFFFFFFF),
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: _light.surface,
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
                  // Full-bleed architectural housing hero fading cleanly into white light surface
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
                              ColoredBox(color: _light.primarySoft),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.0, 0.24, 0.62, 0.88, 1.0],
                              colors: [
                                Color(0x450A0F0E),
                                Color(0x00FFFFFF),
                                Color(0x99FFFFFF),
                                Color(0xF2FFFFFF),
                                Color(0xFFFFFFFF),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Foreground always-light editorial login content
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
                                    Center(
                                      child: Container(
                                        width: 60,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          color: _light.surface,
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withValues(
                                                alpha: 0.08,
                                              ),
                                              blurRadius: 20,
                                              offset: const Offset(0, 6),
                                            ),
                                          ],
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
                                      style: lightTheme.textTheme.headlineLarge
                                          ?.copyWith(
                                            color: _light.ink,
                                            fontSize: 28,
                                            letterSpacing: -0.5,
                                          ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Kawasan ${HomeeyConstants.estateName}',
                                      textAlign: .center,
                                      style: lightTheme.textTheme.bodyMedium
                                          ?.copyWith(color: _light.secondary),
                                    ),
                                    if (!EnvConfig.isSupabaseConfigured) ...[
                                      const SizedBox(height: 16),
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: _light.warnBg,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          'Server belum tersambung.',
                                          textAlign: .center,
                                          style: lightTheme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: _light.warnInk,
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
                                      cursorColor: _light.primary,
                                      style: lightTheme.textTheme.bodyLarge
                                          ?.copyWith(color: _light.ink),
                                      decoration: _lightInputDecoration(
                                        lightTheme,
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
                                      cursorColor: _light.primary,
                                      style: lightTheme.textTheme.bodyLarge
                                          ?.copyWith(color: _light.ink),
                                      decoration: _lightInputDecoration(
                                        lightTheme,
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
                                            color: _light.secondary,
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
                                                context.push(
                                                  '/forgot-password',
                                                );
                                              },
                                        style: TextButton.styleFrom(
                                          foregroundColor: _light.primary,
                                          minimumSize: const Size(48, 40),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4,
                                          ),
                                        ),
                                        child: Text(
                                          'Lupa kata sandi?',
                                          style: lightTheme.textTheme.labelSmall
                                              ?.copyWith(
                                                color: _light.primary,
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
                                          color: _light.errorSoft,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          crossAxisAlignment: .start,
                                          children: [
                                            Icon(
                                              LucideIcons.circleAlert,
                                              size: 18,
                                              color: _light.error,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                state.errorMessage!,
                                                style: lightTheme
                                                    .textTheme
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: _light.error,
                                                      fontWeight: .w500,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 14),
                                    SizedBox(
                                      height: 54,
                                      child: FilledButton(
                                        onPressed: (isLoading || isLocked)
                                            ? null
                                            : _onSubmit,
                                        style: FilledButton.styleFrom(
                                          backgroundColor: _light.primary,
                                          foregroundColor: _light.onPrimary,
                                          disabledBackgroundColor: _light
                                              .primary
                                              .withValues(alpha: 0.55),
                                          disabledForegroundColor:
                                              _light.onPrimary,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                          ),
                                        ),
                                        child: isLoading
                                            ? SizedBox(
                                                width: 20,
                                                height: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 2.2,
                                                      color: _light.onPrimary,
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
                                                    style: lightTheme
                                                        .textTheme
                                                        .labelLarge
                                                        ?.copyWith(
                                                          color:
                                                              _light.onPrimary,
                                                          fontWeight: .w700,
                                                        ),
                                                  ),
                                                  if (!isLocked) ...[
                                                    const SizedBox(width: 6),
                                                    Icon(
                                                      LucideIcons.chevronRight,
                                                      size: 18,
                                                      color: _light.onPrimary,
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
                                            : () => _openDemoAccountsSheet(
                                                lightTheme,
                                              ),
                                        style: TextButton.styleFrom(
                                          foregroundColor: _light.secondary,
                                          minimumSize: const Size(48, 44),
                                        ),
                                        child: Text(
                                          'Coba akun contoh',
                                          style: lightTheme.textTheme.labelSmall
                                              ?.copyWith(
                                                color: _light.secondary,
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
      ),
    );
  }
}
