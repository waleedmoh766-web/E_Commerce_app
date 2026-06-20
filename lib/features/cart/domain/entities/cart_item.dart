import 'package:ecommerce_app/core/imports/packages_imports.dart';

class CartItem extends Equatable {
  final int id;
  final int quantity;
  final String? title;
  final double? price;
  final String? description;
  final String? category;
  final String? image;

  const CartItem({
    required this.id,
    this.quantity = 1,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
  });

  @override
  List<Object?> get props => [id, quantity, title, price, description, category, image];

  CartItem copyWith({int? quantity, String? title, double? price, String? description, String? category, String? image}) => CartItem(
        id: id,
        quantity: quantity ?? this.quantity,
        title: title ?? this.title,
        price: price ?? this.price,
        description: description ?? this.description,
        category: category ?? this.category,
        image: image ?? this.image,
      );
}