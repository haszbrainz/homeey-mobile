import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:homeey_mobile/shared/presentation/widgets/homeey_logo.dart';
import 'package:homeey_mobile/shared/presentation/widgets/status_chip.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Clean minimal staff header (Teknisi / Pos Keamanan), zero strokes.
class HomeeyRoleHeader extends StatelessWidget {
  const HomeeyRoleHeader({super.key, required this.roleBadge});

  final String roleBadge;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Row(
          children: [
            const HomeeyLogo(size: 28),
            const SizedBox(width: 10),
            StatusChip(label: roleBadge, tone: .ok),
          ],
        ),
        Material(
          color: hc.surfaceContainer,
          borderRadius: BorderRadius.circular(12),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () =>
                context.read<AuthBloc>().add(const AuthEvent.logoutRequested()),
            child: SizedBox(
              width: 48,
              height: 48,
              child: Icon(LucideIcons.logOut, color: hc.ink, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
