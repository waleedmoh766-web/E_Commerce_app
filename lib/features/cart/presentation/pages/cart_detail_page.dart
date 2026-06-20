import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_item_widget.dart';

class CartDetailPage extends StatelessWidget {
  final int cartId;

  const CartDetailPage({super.key, required this.cartId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CartBloc>()..add(CartByIdFetched(cartId: cartId)),
      child: _CartDetailView(cartId: cartId),
    );
  }
}

class _CartDetailView extends StatelessWidget {
  final int cartId;

  const _CartDetailView({required this.cartId});

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Cart #$cartId'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline, color: cs.error),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: BlocListener<CartBloc, CartState>(
        listenWhen: (prev, curr) =>
            prev.isSuccess != curr.isSuccess || prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.successMessage != null) {
            context.showSnackBar(state.successMessage!);
          }
          if (state.isSuccess && state.cart == null) {
            context.pop(true);
          }
          if (state.errorMessage != null) {
            context.showErrorSnackBar(state.errorMessage!);
          }
        },
        child: BlocBuilder<CartBloc, CartState>(
          buildWhen: (prev, curr) =>
              prev.isLoading != curr.isLoading ||
              prev.cart != curr.cart ||
              prev.errorMessage != curr.errorMessage,
          builder: (context, state) {
            if (state.isLoading) return const AppLoading();
            if (state.errorMessage != null) {
              return AppError(
                message: state.errorMessage!,
                onRetry: () => context.read<CartBloc>().add(CartByIdFetched(cartId: cartId)),
              );
            }
            final cart = state.cart;
            if (cart == null) {
              return const AppEmptyState(title: 'Cart not found', subtitle: 'Could not load cart');
            }
            return ListView(
              padding: EdgeInsets.all(16.w),
              children: [
                Row(
                  children: [
                    Text('Cart #${cart.id}', style: tt.titleLarge),
                    const Spacer(),
                    Text('User #${cart.userId}', style: tt.bodyMedium),
                  ],
                ),
                SizedBox(height: 16.h),
                ...cart.products.map((item) => CartItemWidget(
                  item: item,
                  onDelete: () {
                    context.read<CartBloc>().add(CartDeleted(cartId: cart.id));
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
              ],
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
        title: const Text('Delete Cart'),
        content: const Text('Are you sure you want to delete this cart?'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.pop();
              context.read<CartBloc>().add(CartDeleted(cartId: cartId));
            },
            child: Text('Delete', style: TextStyle(color: context.theme.colorScheme.error)),
          ),
        ],
      ),
    );
  }
}