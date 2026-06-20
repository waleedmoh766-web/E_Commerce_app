import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  Future<Either<Failure, Cart>> call(AddToCartParams params) async {
    final data = {
      'userId': params.userId,
      'products': [
        {
          'id': params.productId,
          'quantity': params.quantity,
        },
      ],
    };
    return repository.createCart(data);
  }
}

class AddToCartParams extends Equatable {
  final int userId;
  final int productId;
  final int quantity;

  const AddToCartParams({
    required this.userId,
    required this.productId,
    this.quantity = 1,
  });

  @override
  List<Object?> get props => [userId, productId, quantity];
}
