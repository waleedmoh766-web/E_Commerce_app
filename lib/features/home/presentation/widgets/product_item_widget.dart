import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';

class ProductItemWidget extends StatelessWidget {
  final String title;
  final String price;
  final String image;
  final VoidCallback? onTap;

  const ProductItemWidget({
    super.key,
    required this.title,
    required this.image,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Hero(
              tag: 'Hero{$title}',
              child: AppImage(
                imageUrl: image,
                width: 160.w,
                height: 150.h,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(title, style: tt.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
          SizedBox(height: 4.h),
          Text('\$$price', style: tt.titleMedium?.copyWith(color: cs.primary)),
        ],
      ),
    );
  }
}
