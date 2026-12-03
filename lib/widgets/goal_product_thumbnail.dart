import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// A missing or expired shop image never hides the goal itself.
class GoalProductThumbnail extends StatelessWidget {
  const GoalProductThumbnail({
    super.key,
    this.url,
    this.size = 40,
    this.icon = Icons.flag_outlined,
  });

  final String? url;
  final double size;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: AppColors.tealSoft,
      child: Center(
        child: Icon(icon, color: AppColors.tealInk, size: size * .6),
      ),
    );
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: url == null
            ? fallback
            : Image.network(
                url!,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => fallback,
                loadingBuilder: (_, child, loading) =>
                    loading == null ? child : fallback,
              ),
      ),
    );
  }
}
