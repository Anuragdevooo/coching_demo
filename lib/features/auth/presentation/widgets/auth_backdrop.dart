import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class AuthBackdrop extends StatelessWidget {
  const AuthBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: isDark ? AppColors.darkBackdrop : AppColors.lightBackdrop,
      ),
      child: Stack(
        children: [
          _Blob(
            top: -size.width * 0.4,
            right: -size.width * 0.35,
            color: AppColors.brandPrimary.withValues(alpha: 0.18),
            size: size.width,
          ),
          _Blob(
            bottom: -size.width * 0.5,
            left: -size.width * 0.4,
            color: AppColors.brandSecondary.withValues(alpha: 0.14),
            size: size.width,
          ),
          child,
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.color,
    required this.size,
  });

  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color, color.withValues(alpha: 0)],
            ),
          ),
        ),
      ),
    );
  }
}
