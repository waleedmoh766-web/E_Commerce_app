import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CatogeryItemWidget extends StatelessWidget {
  final String catogeryName;
  final VoidCallback? onPress;
  final bool isSelected;
  const CatogeryItemWidget({
    super.key,
    required this.catogeryName,
    this.onPress,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress ?? () {},
      child: Padding(
        padding: EdgeInsetsDirectional.only(end: 8.w),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryColor : Colors.transparent,
            border: isSelected
                ? null
                : Border.all(color: Colors.grey, width: 0.5.w),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Text(
            catogeryName,
            style: AppStyles.black16w500Style.copyWith(
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),

          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 7.h),
        ),
      ),
    );
  }
}
