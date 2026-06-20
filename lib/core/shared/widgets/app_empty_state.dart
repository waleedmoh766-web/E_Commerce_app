import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';

class AppEmptyState extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final IconData? icon;
  final VoidCallback? onAction;
  final String? actionLabel;

  const AppEmptyState({
    super.key,
    this.title,
    this.subtitle,
    this.icon,
    this.onAction,
    this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 16.h,
          children: [
            Icon(icon ?? Icons.inbox_outlined, size: 80.r, color: cs.outline),
            if (title != null)
              Text(
                title!,
                style: tt.titleLarge?.copyWith(color: cs.onSurface),
                textAlign: TextAlign.center,
              ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            if (onAction != null && actionLabel != null)
              AppButton(
                onPressed: onAction,
                label: actionLabel!,
                variant: ButtonVariant.primary,
              ),
          ],
        ),
      ),
    );
  }
}
