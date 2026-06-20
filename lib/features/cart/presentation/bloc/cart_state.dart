import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart.dart';

class CartState extends Equatable {
  final Cart? cart;
  final List<Cart> allCarts;
  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;
  final String? successMessage;

  const CartState({
    this.cart,
    this.allCarts = const [],
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
    this.successMessage,
  });

  CartState copyWith({
    Cart? cart,
    List<Cart>? allCarts,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
    String? successMessage,
  }) =>
      CartState(
        cart: cart ?? this.cart,
        allCarts: allCarts ?? this.allCarts,
        isLoading: isLoading ?? this.isLoading,
        isSuccess: isSuccess ?? this.isSuccess,
        errorMessage: errorMessage ?? this.errorMessage,
        successMessage: successMessage ?? this.successMessage,
      );

  @override
  List<Object?> get props => [cart, allCarts, isLoading, isSuccess, errorMessage, successMessage];
}
