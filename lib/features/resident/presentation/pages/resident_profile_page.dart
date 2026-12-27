import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:homeey_mobile/shared/presentation/widgets/theme_switcher.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ResidentProfilePage extends StatelessWidget {
  const ResidentProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          prev.feedbackMessage != curr.feedbackMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.feedbackMessage ?? state.errorMessage;
        if (msg != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(msg)));
          context.read<AuthBloc>().add(const AuthEvent.clearFeedback());
        }
      },
      builder: (context, state) {
        final profile = state.profile;
        if (profile == null) return const SizedBox.shrink();

        final phone = profile.phoneWa?.trim() ?? '';
        final hasPhone = phone.isNotEmpty;
        final email = profile.residentEmail?.trim() ?? '';

        final detailSubtitle = switch ((email.isNotEmpty, hasPhone)) {
          (true, true) => '$email · +$phone',
          (true, false) => email,
          (false, true) => '+$phone · Tambah email',
          (false, false) => 'Lengkapi nama, email, dan nomor HP',
        };

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 108),
          children: [
            Text('Profil', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            GlassCard(
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: hc.primarySoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(LucideIcons.user, size: 24, color: hc.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          profile.fullName,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontSize: 17),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${profile.residentTypeLabel} · Blok ${profile.unitCode ?? '-'}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Akun', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 10),
            GlassCard(
              onTap: () => context.push('/resident/profile-detail'),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: hc.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      LucideIcons.userPen,
                      size: 20,
                      color: hc.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Detail diri',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          detailSubtitle,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(LucideIcons.chevronRight, size: 18, color: hc.secondary),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text('Tampilan', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 10),
            const ThemeSwitcher(),
            const SizedBox(height: 24),
            Text(
              'Privasi & notifikasi',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(
                children: [
                  _ConsentTile(
                    title: 'Gunakan sensor kondisi rumah',
                    subtitle:
                        'Jika dimatikan, perawatan tetap berjalan dari laporan dan kunjungan rutin.',
                    value: profile.consentSensor,
                    onChanged: state.isUpdatingPrivacy
                        ? null
                        : (v) => context.read<AuthBloc>().add(
                            AuthEvent.privacyUpdated(
                              consentSensor: v,
                              consentDeveloperTech:
                                  profile.consentDeveloperTech,
                              consentWa: profile.consentWa,
                            ),
                          ),
                  ),
                  _ConsentTile(
                    title: 'Bagikan catatan perbaikan ke developer',
                    subtitle:
                        'Hanya ringkasan kondisi rumah, tanpa nomor atau data pribadi Anda.',
                    value: profile.consentDeveloperTech,
                    onChanged: state.isUpdatingPrivacy
                        ? null
                        : (v) => context.read<AuthBloc>().add(
                            AuthEvent.privacyUpdated(
                              consentSensor: profile.consentSensor,
                              consentDeveloperTech: v,
                              consentWa: profile.consentWa,
                            ),
                          ),
                  ),
                  _ConsentTile(
                    title: 'Kabar lewat WhatsApp',
                    subtitle: hasPhone
                        ? 'Dikirim ke +$phone untuk info laporan dan pengingat perawatan.'
                        : 'Isi nomor HP di menu Detail diri agar kabar otomatis bisa dikirim.',
                    value: profile.consentWa,
                    onChanged: state.isUpdatingPrivacy
                        ? null
                        : (v) => context.read<AuthBloc>().add(
                            AuthEvent.privacyUpdated(
                              consentSensor: profile.consentSensor,
                              consentDeveloperTech:
                                  profile.consentDeveloperTech,
                              consentWa: v,
                            ),
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryCtaButton(
              label: 'Keluar dari akun',
              variant: .outlined,
              onPressed: () => context.read<AuthBloc>().add(
                const AuthEvent.logoutRequested(),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ConsentTile extends StatelessWidget {
  const _ConsentTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      value: value,
      onChanged: onChanged,
      title: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: .w600),
      ),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.labelSmall),
    );
  }
}
