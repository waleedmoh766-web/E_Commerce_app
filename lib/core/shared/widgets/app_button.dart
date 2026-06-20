import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';

enum ButtonVariant { primary, secondary, outline }
enum ButtonSize { small, medium, large }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final ButtonVariant variant;
  final ButtonSize size;
  final IconData? icon;
  final double? width;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;

    return SizedBox(
      width: width ?? double.infinity,
      height: _getHeight(),
      child: Material(
        color: _getBackgroundColor(cs),
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: isDisabled || isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(12.r),
          child: Center(
            child: isLoading
                ? SizedBox(
                    height: _getIconSize(),
                    width: _getIconSize(),
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(_getTextColor(cs)),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 8.w,
                    children: [
                      if (icon != null)
                        Icon(icon, color: _getTextColor(cs), size: _getIconSize()),
                      Text(label, style: _getTextStyle(context)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  double _getHeight() => switch (size) {
        ButtonSize.small => 36.h,
        ButtonSize.medium => 48.h,
        ButtonSize.large => 56.h,
      };

  double _getIconSize() => switch (size) {
        ButtonSize.small => 16.r,
        ButtonSize.medium => 20.r,
        ButtonSize.large => 24.r,
      };

  Color _getBackgroundColor(ColorScheme cs) {
    if (isDisabled) return cs.surfaceContainerHighest;
    return switch (variant) {
      ButtonVariant.primary => cs.primary,
      ButtonVariant.secondary => cs.secondary,
      ButtonVariant.outline => Colors.transparent,
    };
  }

  Color _getTextColor(ColorScheme cs) {
    if (isDisabled) return cs.onSurfaceVariant;
    return switch (variant) {
      ButtonVariant.primary => cs.onPrimary,
      ButtonVariant.secondary => cs.onSecondary,
      ButtonVariant.outline => cs.primary,
    };
  }

  TextStyle? _getTextStyle(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;
    return tt.labelLarge?.copyWith(color: _getTextColor(cs));
  }
}
