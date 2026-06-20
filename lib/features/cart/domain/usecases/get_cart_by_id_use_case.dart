import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class GetCartByIdUseCase {
  final CartRepository repository;

  GetCartByIdUseCase(this.repository);

  Future<Either<Failure, Cart>> call(int id) async {
    return repository.getCartById(id);
  }
}