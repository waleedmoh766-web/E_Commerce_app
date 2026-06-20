import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';

class Cart extends Equatable {
  final int id;
  final int userId;
  final String date;
  final List<CartItem> products;

  const Cart({
    required this.id,
    required this.userId,
    required this.date,
    required this.products,
  });

  @override
  List<Object?> get props => [id, userId, date, products];
}
