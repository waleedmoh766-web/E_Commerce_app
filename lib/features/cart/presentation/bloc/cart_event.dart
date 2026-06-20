import 'package:ecommerce_app/core/imports/packages_imports.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class CartFetched extends CartEvent {
  const CartFetched();
}

class AllCartsFetched extends CartEvent {
  const AllCartsFetched();
}

class CartByIdFetched extends CartEvent {
  final int cartId;

  const CartByIdFetched({required this.cartId});

  @override
  List<Object?> get props => [cartId];
}

class ProductAddedToCart extends CartEvent {
  final int productId;
  final int quantity;

  const ProductAddedToCart({
    required this.productId,
    this.quantity = 1,
  });

  @override
  List<Object?> get props => [productId, quantity];
}

class CartItemQuantityUpdated extends CartEvent {
  final int cartId;
  final int userId;
  final int productId;
  final int quantity;

  const CartItemQuantityUpdated({
    required this.cartId,
    required this.userId,
    required this.productId,
    required this.quantity,
  });

  @override
  List<Object?> get props => [cartId, userId, productId, quantity];
}

class CartItemRemoved extends CartEvent {
  final int cartId;
  final int userId;
  final int productId;

  const CartItemRemoved({
    required this.cartId,
    required this.userId,
    required this.productId,
  });

  @override
  List<Object?> get props => [cartId, userId, productId];
}

class CartDeleted extends CartEvent {
  final int cartId;

  const CartDeleted({required this.cartId});

  @override
  List<Object?> get props => [cartId];
}
