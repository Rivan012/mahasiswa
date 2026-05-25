import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class NeoPanel extends StatelessWidget {
  const NeoPanel({
    required this.child,
    this.color = Colors.white,
    this.padding,
    this.margin,
    this.onTap,
    super.key,
  });

  final Widget child;
  final Color color;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final panel = Container(
      margin: margin,
      transform: Matrix4.translationValues(-4, -4, 0),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: AppTheme.ink, width: 3),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: AppTheme.ink, offset: Offset(6, 6), blurRadius: 0),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(16),
        child: child,
      ),
    );

    if (onTap == null) return panel;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: panel,
    );
  }
}
