import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Clean stroke-free top bar with 48x48 touch target back button.
class HomeeySubHeader extends StatelessWidget {
  const HomeeySubHeader({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    return Row(
      children: [
        Material(
          color: hc.surfaceContainer,
          borderRadius: BorderRadius.circular(12),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onBack ?? () => context.pop(),
            child: SizedBox(
              width: 48,
              height: 48,
              child: Icon(LucideIcons.arrowLeft, color: hc.ink, size: 20),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: .ellipsis,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        ?trailing,
      ],
    );
  }
}
