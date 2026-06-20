import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class GetAllCartsUseCase {
  final CartRepository repository;

  GetAllCartsUseCase(this.repository);

  Future<Either<Failure, List<Cart>>> call() async {
    return repository.getAllCarts();
  }
}