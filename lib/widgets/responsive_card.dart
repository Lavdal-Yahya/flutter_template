import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/responsive_utils.dart';

class ResponsiveCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const ResponsiveCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final radius = ResponsiveUtils.getResponsiveRadius(context, 0.07);
    
    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius ?? BorderRadius.circular(radius),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.surface,
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: elevation ?? 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: padding ?? ResponsiveUtils.getResponsivePadding(
          context,
          horizontal: 0.06,
          vertical: 0.018,
        ),
        child: child,
      ),
    );
  }
}
