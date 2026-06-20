import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart.dart';

abstract class CartRepository {
  Future<Either<Failure, List<Cart>>> getAllCarts();
  Future<Either<Failure, Cart>> getCartById(int id);
  Future<Either<Failure, Cart>> getUserCart(int userId);
  Future<Either<Failure, Cart>> createCart(Map<String, dynamic> data);
  Future<Either<Failure, Cart>> updateCart(int id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteCart(int id);
}
