import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddresItemWidget extends StatelessWidget {
  final String? addressDetails;
  final String? address;
  const AddresItemWidget({
    super.key,
    required this.addressDetails,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 16.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 0.5.w),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            Icon(
              Icons.place_outlined,
              color: AppColors.primaryColor,
              size: 30.sp,
            ),
            WidthSpace(8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(address ?? '', style: AppStyles.black15BoldStyle),
                HeightSpace(8),
                Text(addressDetails ?? '', style: AppStyles.grey12MediumStyle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
