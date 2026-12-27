import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_logo.dart';

/// Branded launch splash with calm, two-stage Homeey arch + leaf animation.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _auraFade;
  late final Animation<double> _archProgress;
  late final Animation<double> _leafProgress;
  late final Animation<double> _textFade;
  late final Animation<double> _textSlide;
  late final Animation<double> _loaderSweep;

  bool _animationDone = false;
  bool _dispatched = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1550),
    );

    _auraFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );
    _archProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.44, curve: Curves.easeOutCubic),
    );
    _leafProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.22, 0.66, curve: Curves.easeOutBack),
    );
    _textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 0.78, curve: Curves.easeOut),
    );
    _textSlide = Tween<double>(begin: 14, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.42, 0.78, curve: Curves.easeOutCubic),
      ),
    );
    _loaderSweep = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1.0, curve: Curves.easeInOutCubic),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _animationDone = true;
        _tryProceed(context.read<AuthBloc>().state);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1.0;
        _animationDone = true;
        _tryProceed(context.read<AuthBloc>().state);
      } else {
        _controller.forward();
      }
    });
  }

  void _tryProceed(AuthState authState) {
    if (_dispatched || !_animationDone) return;
    final authReady =
        authState.status != AuthStatus.initial &&
        authState.status != AuthStatus.loading;
    if (!authReady) return;
    _dispatched = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final isDark = hc.mode == HomeeyThemeMode.dark;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) => _tryProceed(state),
      child: HomeeyBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        const Spacer(flex: 3),
                        SizedBox(
                          width: 152,
                          height: 152,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Ultra-soft tonal emerald halo (zero stroke, no harsh drop shadow)
                              Opacity(
                                opacity:
                                    _auraFade.value * (isDark ? 0.20 : 0.14),
                                child: Transform.scale(
                                  scale: 0.78 + 0.22 * _auraFade.value,
                                  child: Container(
                                    width: 148,
                                    height: 148,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: RadialGradient(
                                        colors: [
                                          const Color(0xFF3E9C4B),
                                          const Color(
                                            0xFF3E9C4B,
                                          ).withValues(alpha: 0.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              HomeeyLogoMark(
                                size: 96,
                                archProgress: _archProgress.value,
                                leafProgress: _leafProgress.value,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Opacity(
                          opacity: _textFade.value,
                          child: Transform.translate(
                            offset: Offset(0, _textSlide.value),
                            child: Column(
                              children: [
                                Text(
                                  'Homeey',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                        fontSize: 32,
                                        letterSpacing: -0.6,
                                        color: hc.ink,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Perawatan & keamanan hunian',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: hc.secondary),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(flex: 3),
                        // Minimal pill progress sweep
                        Opacity(
                          opacity: _textFade.value,
                          child: Container(
                            width: 68,
                            height: 4,
                            decoration: BoxDecoration(
                              color: hc.surfaceContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: _loaderSweep.value.clamp(
                                  0.12,
                                  1.0,
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: hc.primary,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
