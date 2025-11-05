import 'package:ecommerce_app/core/styling/app_assets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class LodingWidget extends StatelessWidget {
  final double? width;
  final double? height;
  const LodingWidget({super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width,
      height: height ?? MediaQuery.of(context).size.height,
      child: Center(
        child: LottieBuilder.asset(
          AppAssets.lottieIcon,
          width: width ?? 1000.sp,
          height: height ?? 1000.sp,
        ),
      ),
    );
  }
}
