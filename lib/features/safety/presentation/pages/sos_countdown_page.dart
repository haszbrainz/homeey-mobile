import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';

class SosCountdownPage extends StatefulWidget {
  const SosCountdownPage({
    super.key,
    required this.reportType,
    required this.note,
  });

  final String reportType;
  final String note;

  @override
  State<SosCountdownPage> createState() => _SosCountdownPageState();
}

class _SosCountdownPageState extends State<SosCountdownPage> {
  int _remaining = 5;
  Timer? _timer;
  bool _dispatched = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remaining <= 1) {
        timer.cancel();
        _dispatchNow();
      } else {
        setState(() => _remaining--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _dispatchNow() {
    if (_dispatched) return;
    _dispatched = true;
    _timer?.cancel();
    context.read<SafetyBloc>().add(
      SafetyEvent.sosSubmitted(
        reportType: widget.reportType,
        note: widget.note,
      ),
    );
  }

  void _cancel() {
    _timer?.cancel();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Panggilan darurat dibatalkan.')),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final unit = context.select(
      (AuthBloc b) => b.state.profile?.unitCode ?? '',
    );

    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: BlocConsumer<SafetyBloc, SafetyState>(
            listener: (context, state) {
              if (state.lastCreatedReport != null) {
                final created = state.lastCreatedReport!;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Panggilan darurat terkirim ke petugas keamanan dan pengelola.',
                    ),
                  ),
                );
                context.read<SafetyBloc>().add(
                  const SafetyEvent.clearFeedback(),
                );
                context.pushReplacement('/resident/safety/${created.id}');
              } else if (state.errorMessage != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
                context.read<SafetyBloc>().add(
                  const SafetyEvent.clearFeedback(),
                );
                context.pop();
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    GlassCard(
                      backgroundColor: hc.errorSoft,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: hc.error,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '$_remaining',
                                style: Theme.of(context).textTheme.headlineLarge
                                    ?.copyWith(
                                      fontSize: 36,
                                      color: Colors.white,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Panggilan darurat dikirim dalam $_remaining detik',
                            textAlign: .center,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${widget.reportType} · Unit $unit',
                            style: Theme.of(
                              context,
                            ).textTheme.titleMedium?.copyWith(color: hc.error),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Petugas keamanan dan pengelola menerima lokasi rumah Anda. Batalkan jika tidak sengaja.',
                            textAlign: .center,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    PrimaryCtaButton(
                      label: 'Kirim sekarang',
                      variant: .sos,
                      isLoading: state.isSubmitting,
                      onPressed: _dispatchNow,
                    ),
                    const SizedBox(height: 10),
                    PrimaryCtaButton(
                      label: 'Batalkan',
                      variant: .outlined,
                      onPressed: state.isSubmitting ? null : _cancel,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
