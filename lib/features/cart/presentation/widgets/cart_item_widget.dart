import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final VoidCallback? onDelete;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  const CartItemWidget({
    super.key,
    required this.item,
    this.onDelete,
    this.onIncrement,
    this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: cs.surface,
          border: Border.all(color: cs.outline.withValues(alpha: 0.3), width: 0.5.w),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 79.h,
              width: 83.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: cs.surfaceContainerHighest,
              ),
              child: Center(
                child: Icon(Icons.shopping_bag, color: cs.primary, size: 32.r),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.title ?? 'Product #${item.id}', style: tt.titleSmall),
                      GestureDetector(
                        onTap: onDelete,
                        child: Icon(Icons.delete, color: cs.error, size: 20.r),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    children: [
                      Text('\$${(item.price ?? item.id * 10).toStringAsFixed(2)}',
                          style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: onDecrement,
                            child: Container(
                              alignment: Alignment.center,
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                border: Border.all(color: cs.outline, width: 0.5.w),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(Icons.remove, size: 17.r),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text('${item.quantity}', style: tt.titleSmall),
                          SizedBox(width: 8.w),
                          GestureDetector(
                            onTap: onIncrement,
                            child: Container(
                              alignment: Alignment.center,
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                border: Border.all(color: cs.outline, width: 0.5.w),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(Icons.add, size: 17.r),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
