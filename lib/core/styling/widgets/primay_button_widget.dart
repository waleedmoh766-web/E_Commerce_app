import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimayButtonWidget extends StatelessWidget {
  final String? buttonText;
  final Color? buttonColor;
  final double? width;
  final double? height;
  final double? bordersRadius;
  final double? side;
  final Color? textColor;
  final double? fontSize;
  final void Function()? onPress;
  final Widget? icon;
  final Widget? tralingIcon;
  final bool isLoding;

  const PrimayButtonWidget({
    super.key,
    this.buttonText,
    this.buttonColor,
    this.side,
    this.width,
    this.height,
    this.bordersRadius,
    this.fontSize,
    this.textColor,
    this.onPress,
    this.icon,
    this.tralingIcon,
    this.isLoding = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPress,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          side:
              BorderSide(color: Color(0xffCCCCCC), width: 1) ??
              const BorderSide(color: Colors.white, width: 1),
          borderRadius: BorderRadius.circular(bordersRadius ?? 8.r),
        ),
        fixedSize: Size(width ?? 331.w, height ?? 56.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon != null ? icon! : const SizedBox.shrink(),
          icon != null ? const WidthSpace(10) : const SizedBox.shrink(),
          isLoding
              ? SizedBox(
                  width: 30.sp,
                  height: 30.sp,
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                )
              : Text(
                  buttonText ?? "",
                  style: TextStyle(
                    color: textColor ?? Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: fontSize ?? 16.sp,
                  ),
                ),
          tralingIcon != null ? const WidthSpace(10) : const SizedBox.shrink(),
          tralingIcon != null ? tralingIcon! : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
