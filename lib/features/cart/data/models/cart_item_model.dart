import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    required super.id,
    required super.quantity,
    super.title,
    super.price,
    super.description,
    super.category,
    super.image,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? json['productId'] ?? 0,
      quantity: json['quantity'] ?? 1,
      title: json['title'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      description: json['description'] as String?,
      category: json['category'] as String?,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'quantity': quantity,
        if (title != null) 'title': title,
        if (price != null) 'price': price,
        if (description != null) 'description': description,
        if (category != null) 'category': category,
        if (image != null) 'image': image,
      };
}