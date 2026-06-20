import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:ecommerce_app/features/cart/data/models/cart_model.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Cart>>> getAllCarts() async {
    try {
      final data = await remoteDataSource.getAllCarts();
      final carts = data.map((e) => CartModel.fromJson(e as Map<String, dynamic>)).toList();
      return Right(carts);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch carts'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> getCartById(int id) async {
    try {
      final data = await remoteDataSource.getCartById(id);
      final cart = CartModel.fromJson(data);
      return Right(cart);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch cart'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> getUserCart(int userId) async {
    try {
      final data = await remoteDataSource.getUserCart(userId);
      final cart = CartModel.fromJson(data);
      return Right(cart);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch user cart'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> createCart(Map<String, dynamic> data) async {
    try {
      final result = await remoteDataSource.createCart(data);
      final cart = CartModel.fromJson(result);
      return Right(cart);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create cart'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Cart>> updateCart(int id, Map<String, dynamic> data) async {
    try {
      final result = await remoteDataSource.updateCart(id, data);
      final cart = CartModel.fromJson(result);
      return Right(cart);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update cart'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCart(int id) async {
    try {
      await remoteDataSource.deleteCart(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete cart'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
