import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final EdgeInsets padding;
  final double elevation;
  final bool hasBorder;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16),
    this.elevation = 2,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;

    return Material(
      elevation: elevation,
      borderRadius: BorderRadius.circular(16.r),
      color: backgroundColor ?? cs.surfaceContainerHighest,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: hasBorder
                ? Border.all(color: cs.outline.withValues(alpha: 0.3), width: 1)
                : null,
          ),
          child: child,
        ),
      ),
    );
  }
}
