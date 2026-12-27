import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/features/safety/presentation/bloc/safety_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';

class ObservationPage extends StatefulWidget {
  const ObservationPage({super.key});

  @override
  State<ObservationPage> createState() => _ObservationPageState();
}

class _ObservationPageState extends State<ObservationPage> {
  String? _selectedType;
  String _targetLocation = 'Area umum kawasan';
  bool _isAnonymous = false;
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _selectedType != null &&
      _descCtrl.text.trim().length >= 5 &&
      _descCtrl.text.length <= 200;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final myUnit = context.select(
      (AuthBloc b) => b.state.profile?.unitCode ?? '',
    );
    final locations = [
      'Area umum kawasan',
      ...HomeeyConstants.allUnitCodes.where((u) => u != myUnit),
    ];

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
                      'Laporan terkirim. Petugas akan memverifikasi.',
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
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: HomeeySubHeader(title: 'Laporan sekitar'),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      children: [
                        GlassCard(
                          child: Text(
                            'Laporkan hanya hal yang Anda lihat atau dengar. Jangan menghadapi langsung. '
                            'Laporan ini bukan tuduhan, petugas akan mengecek langsung di lokasi.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Apa yang terjadi?',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 10),
                        for (
                          var i = 0;
                          i < HomeeyConstants.observationTypes.length;
                          i += 2
                        ) ...[
                          if (i > 0) const SizedBox(height: 8),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: .stretch,
                              children: [
                                for (var col = 0; col < 2; col++) ...[
                                  if (col > 0) const SizedBox(width: 8),
                                  Expanded(
                                    child:
                                        i + col <
                                            HomeeyConstants
                                                .observationTypes
                                                .length
                                        ? Builder(
                                            builder: (context) {
                                              final label = HomeeyConstants
                                                  .observationTypes[i + col];
                                              final selected =
                                                  _selectedType == label;
                                              return GlassCard(
                                                backgroundColor: selected
                                                    ? hc.primarySoft
                                                    : hc.surfaceContainer,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 12,
                                                    ),
                                                onTap: () => setState(
                                                  () => _selectedType = label,
                                                ),
                                                child: ConstrainedBox(
                                                  constraints:
                                                      const BoxConstraints(
                                                        minHeight: 40,
                                                      ),
                                                  child: Center(
                                                    child: Text(
                                                      label,
                                                      textAlign: .center,
                                                      maxLines: 2,
                                                      overflow: .ellipsis,
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .labelSmall
                                                          ?.copyWith(
                                                            fontSize: 12.5,
                                                            fontWeight: .w600,
                                                            color: selected
                                                                ? hc.primary
                                                                : hc.ink,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                        : const SizedBox.shrink(),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        Text(
                          'Lokasi',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _targetLocation,
                          dropdownColor: hc.surface,
                          items: locations
                              .map(
                                (loc) => DropdownMenuItem(
                                  value: loc,
                                  child: Text(loc),
                                ),
                              )
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _targetLocation = v);
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Ceritakan kejadiannya',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _descCtrl,
                          maxLength: 200,
                          maxLines: 3,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            hintText:
                                'Apa yang terlihat atau terdengar, kapan, dan di mana?',
                          ),
                        ),
                        const SizedBox(height: 8),
                        GlassCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          child: CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            controlAffinity: ListTileControlAffinity.leading,
                            value: _isAnonymous,
                            title: const Text('Sembunyikan nama saya (anonim)'),
                            subtitle: Text(
                              'Identitas tidak ditampilkan ke petugas maupun penghuni lain (maksimal 3 laporan per jam).',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            onChanged: (v) =>
                                setState(() => _isAnonymous = v ?? false),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: PrimaryCtaButton(
                      label: 'Kirim laporan',
                      isLoading: state.isSubmitting,
                      onPressed: _isValid
                          ? () => context.read<SafetyBloc>().add(
                              SafetyEvent.observationSubmitted(
                                reportType: _selectedType!,
                                targetLocation: _targetLocation,
                                description: _descCtrl.text.trim(),
                                isAnonymous: _isAnonymous,
                              ),
                            )
                          : null,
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
