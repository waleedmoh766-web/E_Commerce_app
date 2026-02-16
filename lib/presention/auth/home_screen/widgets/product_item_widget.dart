import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItemWidget extends StatelessWidget {
  final String title;
  final String price;
  final String image;
  final void Function()? onTap;

  const ProductItemWidget({
    super.key,
    required this.title,
    required this.image,
    this.onTap,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Hero(
                tag: 'Hero{$title}',
                child: CachedNetworkImage(
                  width: 160.w,
                  height: 150.h,
                  fit: BoxFit.cover,
                  imageUrl: image,
                ),
              ),
            ),
            HeightSpace(8),
            Text(maxLines: 1, title, style: AppStyles.black16w500Style),
            HeightSpace(4),
            Text(price, style: AppStyles.black16w500Style),
          ],
        ),
      ),
    );
  }
}
