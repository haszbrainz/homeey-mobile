import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/core/theme/theme_cubit.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Clean stroke-free Light/Dark appearance toggle for Profil.
class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return BlocBuilder<ThemeCubit, HomeeyThemeMode>(
      builder: (context, activeMode) {
        final isDark = activeMode == HomeeyThemeMode.dark;
        return GlassCard(
          padding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: compact ? 6 : 10,
          ),
          onTap: () => context.read<ThemeCubit>().toggleDark(!isDark),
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
                  isDark ? LucideIcons.moon : LucideIcons.sun,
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
                      'Mode gelap',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isDark ? 'Tampilan gelap aktif' : 'Tampilan terang aktif',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              Switch(
                value: isDark,
                onChanged: (v) => context.read<ThemeCubit>().toggleDark(v),
              ),
            ],
          ),
        );
      },
    );
  }
}
