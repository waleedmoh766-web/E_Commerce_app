import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitilePriceWidget extends StatelessWidget {
  final String title;
  final String price;
  const TitilePriceWidget({
    super.key,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Text(
            title,
            style: AppStyles.grey12MediumStyle.copyWith(fontSize: 15.sp),
          ),
          const Spacer(),
          Text(price, style: AppStyles.black15BoldStyle),
        ],
      ),
    );
  }
}
