import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_bloc.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_event.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_state.dart';

class ProductDetailPage extends StatelessWidget {
  final Product? product;
  final int? productId;

  const ProductDetailPage({super.key, this.product, this.productId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) {
          final bloc = sl<ProductBloc>();
          if (product == null && productId != null) {
            bloc.add(SingleProductFetched(productId: productId!));
          }
          return bloc;
        }),
        BlocProvider.value(value: sl<CartBloc>()),
      ],
      child: _ProductDetailView(product: product, productId: productId),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  final Product? product;
  final int? productId;

  const _ProductDetailView({this.product, this.productId});

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;

    return BlocListener<ProductBloc, ProductState>(
      listenWhen: (prev, curr) =>
          prev.isSuccess != curr.isSuccess || prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        if (state.isSuccess) {
          context.showSnackBar(state.successMessage ?? 'Product deleted');
          context.pop();
        }
        if (state.errorMessage != null) {
          context.showErrorSnackBar(state.errorMessage!);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline, color: cs.error),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: product != null
          ? _ProductContent(product: product!)
          : BlocBuilder<ProductBloc, ProductState>(
              buildWhen: (prev, curr) =>
                  prev.isLoading != curr.isLoading ||
                  prev.product != curr.product ||
                  prev.errorMessage != curr.errorMessage,
              builder: (context, state) {
                if (state.isLoading) return const AppLoading();
                if (state.errorMessage != null) {
                  return AppError(
                    message: state.errorMessage!,
                    onRetry: () => context.read<ProductBloc>().add(
                      SingleProductFetched(productId: productId!),
                    ),
                  );
                }
                if (state.product != null) {
                  return _ProductContent(product: state.product!);
                }
                return const AppEmptyState(
                  title: 'Product not found',
                  subtitle: 'Could not load product details',
                );
              },
            ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Product'),
        content: const Text('Are you sure you want to delete this product?'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.pop();
              final id = product?.id ?? productId;
              if (id != null) {
                context.read<ProductBloc>().add(ProductDeleted(productId: id));
              }
            },
            child: Text('Delete', style: TextStyle(color: context.theme.colorScheme.error)),
          ),
        ],
      ),
    );
  }
}

class _ProductContent extends StatelessWidget {
  final Product product;

  const _ProductContent({required this.product});

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return BlocListener<CartBloc, CartState>(
      listenWhen: (prev, curr) => prev.successMessage != curr.successMessage,
      listener: (context, state) {
        if (state.successMessage != null) {
          context.showSuccessSnackBar(state.successMessage!);
        }
      },
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                Center(
                  child: Hero(
                    tag: 'Hero${product.title}',
                    child: AppImage(
                      imageUrl: product.image,
                      width: 300.w,
                      height: 300.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.title, style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star_rounded, color: Colors.orange, size: 18),
                                SizedBox(width: 4.w),
                                Text(
                                  product.rating.toStringAsFixed(1),
                                  style: tt.labelLarge?.copyWith(
                                    color: Colors.orange.shade800,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '(${product.ratingCount} Reviews)',
                            style: tt.bodyMedium?.copyWith(
                              color: cs.secondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 16.h),
                    decoration: BoxDecoration(
                      color: cs.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(product.description, style: tt.bodyMedium),
                  ),
                SizedBox(height: 150.h),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: cs.surface,
                boxShadow: [
                  BoxShadow(
                    color: cs.outline.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Price', style: tt.bodySmall),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: tt.headlineMedium?.copyWith(color: cs.primary),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 14.w),
                  BlocSelector<CartBloc, CartState, bool>(
                    selector: (state) => state.isLoading,
                    builder: (context, isLoading) {
                      return AppButton(
                        label: 'Add to Cart',
                        width: 200.w,
                        onPressed: isLoading
                            ? null
                            : () {
                                context.read<CartBloc>().add(
                                  ProductAddedToCart(
                                    productId: product.id,
                                    quantity: 1,
                                  ),
                                );
                              },
                        isLoading: isLoading,
                        icon: Icons.shopping_cart,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}