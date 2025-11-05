import 'package:ecommerce_app/future/auth/cart_screen/models/cart_model.dart';

abstract class CartState {}

class LodingCarts extends CartState {}

class CartInitial extends CartState {}

class SuccessGitingCart extends CartState {
  final CartModel cart;

  SuccessGitingCart(this.cart);
}

class ErrorGitingCart extends CartState {
  final String message;

  ErrorGitingCart(this.message);
}

class CartAdding extends CartState {}

class SuccessAddingToCart extends CartState {
  final CartModel cart;

  SuccessAddingToCart(this.cart);
}

class ErorrAddingToCart extends CartState {
  final String message;

  ErorrAddingToCart(this.message);
}
