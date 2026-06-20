import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_state.dart';

class AllCartsPage extends StatelessWidget {
  const AllCartsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CartBloc>()..add(const AllCartsFetched()),
      child: const _AllCartsView(),
    );
  }
}

class _AllCartsView extends StatelessWidget {
  const _AllCartsView();

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('All Carts')),
      body: BlocBuilder<CartBloc, CartState>(
        buildWhen: (prev, curr) =>
            prev.isLoading != curr.isLoading ||
            prev.allCarts != curr.allCarts ||
            prev.errorMessage != curr.errorMessage,
        builder: (context, state) {
          if (state.isLoading) return const AppLoading();
          if (state.errorMessage != null) {
            return AppError(
              message: state.errorMessage!,
              onRetry: () => context.read<CartBloc>().add(const AllCartsFetched()),
            );
          }
          if (state.allCarts.isEmpty) {
            return const AppEmptyState(title: 'No carts', subtitle: 'No carts found');
          }
          return RefreshIndicator(
            onRefresh: () async {
              context.read<CartBloc>().add(const AllCartsFetched());
            },
            child: ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: state.allCarts.length,
              separatorBuilder: (_, __) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final cart = state.allCarts[index];
                return Material(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12.r),
                    onTap: () => context.push(AppRoutes.cartDetail, extra: cart.id),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              color: cs.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(Icons.shopping_cart, color: cs.primary),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Cart #${cart.id}', style: tt.titleSmall),
                                SizedBox(height: 4.h),
                                Text('User #${cart.userId} | ${cart.products.length} items', style: tt.bodySmall),
                              ],
                            ),
                          ),
                          Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}