import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/constants/homeey_constants.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_background.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_sub_header.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

class SosPage extends StatefulWidget {
  const SosPage({super.key});

  @override
  State<SosPage> createState() => _SosPageState();
}

class _SosPageState extends State<SosPage> {
  String? _selectedType;
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _callEmergency(String number) async {
    final uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak dapat membuka dialer untuk $number.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return HomeeyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: HomeeySubHeader(title: 'Bantuan Darurat'),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    GlassCard(
                      backgroundColor: hc.errorSoft,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Jika nyawa terancam, hubungi layanan resmi lebih dulu.',
                            style: Theme.of(
                              context,
                            ).textTheme.titleMedium?.copyWith(color: hc.error),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: HomeeyConstants.officialEmergencyPhones
                                .map((p) {
                                  return OutlinedButton.icon(
                                    onPressed: () => _callEmergency(p.number),
                                    icon: Icon(
                                      LucideIcons.phone,
                                      size: 15,
                                      color: hc.error,
                                    ),
                                    label: Text(
                                      p.label,
                                      style: TextStyle(
                                        color: hc.error,
                                        fontWeight: .w600,
                                      ),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: hc.surface,
                                      side: BorderSide(
                                        color: hc.error.withValues(alpha: 0.45),
                                      ),
                                      minimumSize: const Size(0, 44),
                                    ),
                                  );
                                })
                                .toList(),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Layanan 112 belum tersedia di semua daerah, simpan juga nomor langsung.',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Darurat apa yang terjadi?',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 10),
                    for (
                      var i = 0;
                      i < HomeeyConstants.sosTypes.length;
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
                                child: i + col < HomeeyConstants.sosTypes.length
                                    ? Builder(
                                        builder: (context) {
                                          final label =
                                              HomeeyConstants.sosTypes[i + col];
                                          final selected =
                                              _selectedType == label;
                                          return GlassCard(
                                            backgroundColor: selected
                                                ? hc.dangerBg
                                                : hc.surfaceContainer,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 14,
                                            ),
                                            onTap: () => setState(
                                              () => _selectedType = label,
                                            ),
                                            child: ConstrainedBox(
                                              constraints: const BoxConstraints(
                                                minHeight: 40,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  label,
                                                  textAlign: .center,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall
                                                      ?.copyWith(
                                                        fontSize: 13.5,
                                                        fontWeight: .w600,
                                                        color: selected
                                                            ? hc.error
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
                      'Catatan singkat (opsional)',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _noteController,
                      maxLength: 120,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        hintText: 'Misalnya asap tebal di dapur',
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: PrimaryCtaButton(
                  label: 'Kirim panggilan darurat',
                  variant: .sos,
                  onPressed: _selectedType == null
                      ? null
                      : () => context.push(
                          '/resident/sos-countdown',
                          extra: {
                            'type': _selectedType!,
                            'note': _noteController.text.trim(),
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
