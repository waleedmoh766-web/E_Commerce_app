import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_item_widget.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CartBloc>()..add(const AllCartsFetched()),
      child: const _CartView(),
    );
  }
}

class _CartView extends StatelessWidget {
  const _CartView();

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart', style: tt.headlineMedium),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        buildWhen: (prev, curr) =>
            prev.isLoading != curr.isLoading ||
            prev.cart != curr.cart ||
            prev.errorMessage != curr.errorMessage,
        builder: (context, state) {
          if (state.isLoading) return const AppLoading();

          if (state.errorMessage != null) {
            return AppError(
              message: state.errorMessage!,
              onRetry: () => context.read<CartBloc>().add(const AllCartsFetched()),
            );
          }

          if (state.cart == null || state.cart!.products.isEmpty) {
            return RefreshIndicator(
              color: cs.primary,
              onRefresh: () async {
                context.read<CartBloc>().add(const AllCartsFetched());
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: const AppEmptyState(
                    title: 'Your cart is empty',
                    subtitle: 'Add some items to get started',
                    icon: Icons.shopping_cart_outlined,
                  ),
                ),
              ),
            );
          }

          final cart = state.cart!;

          return RefreshIndicator(
            color: cs.primary,
            onRefresh: () async {
              context.read<CartBloc>().add(const AllCartsFetched());
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  ...cart.products.map((item) => CartItemWidget(
                    item: item,
                    onDelete: () {
                      context.read<CartBloc>().add(CartItemRemoved(
                        cartId: cart.id,
                        userId: cart.userId,
                        productId: item.id,
                      ));
                    },
                    onIncrement: () {
                      context.read<CartBloc>().add(CartItemQuantityUpdated(
                        cartId: cart.id,
                        userId: cart.userId,
                        productId: item.id,
                        quantity: item.quantity + 1,
                      ));
                    },
                    onDecrement: () {
                      if (item.quantity > 1) {
                        context.read<CartBloc>().add(CartItemQuantityUpdated(
                          cartId: cart.id,
                          userId: cart.userId,
                          productId: item.id,
                          quantity: item.quantity - 1,
                        ));
                      }
                    },
                  )),
                  SizedBox(height: 20.h),
                  _buildSummaryRow(context, 'Sub-total', '\$ 5,870'),
                  _buildSummaryRow(context, 'VAT (%)', '\$ 0,00'),
                  _buildSummaryRow(context, 'Shipping fee', '\$ 80'),
                  SizedBox(height: 16.h),
                  Divider(color: cs.outline.withValues(alpha: 0.3)),
                  SizedBox(height: 16.h),
                  _buildSummaryRow(context, 'Total', '\$ 6,650',
                      isTotal: true),
                  SizedBox(height: 16.h),
                  AppButton(
                    label: 'Go To Checkout',
                    onPressed: () => context.push(AppRoutes.address),
                    icon: Icons.payment,
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryRow(BuildContext context, String title, String price,
      {bool isTotal = false}) {
    final tt = context.theme.textTheme;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Text(title, style: tt.bodyMedium?.copyWith(fontSize: 15.sp)),
          const Spacer(),
          Text(
            price,
            style: isTotal
                ? tt.titleLarge
                : tt.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
