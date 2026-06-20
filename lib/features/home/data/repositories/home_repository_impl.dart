import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:ecommerce_app/features/home/data/models/category_model.dart';
import 'package:ecommerce_app/features/home/data/models/product_model.dart';
import 'package:ecommerce_app/features/home/domain/entities/category.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final data = await remoteDataSource.getProducts();
      final products = data.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch products'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getProductsByCategory(String categoryName) async {
    try {
      final data = await remoteDataSource.getProductsByCategory(categoryName);
      final products = data.map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList();
      return Right(products);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch products'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    try {
      final data = await remoteDataSource.getCategories();
      final categories = data.map((e) => CategoryModel(e as String)).toList();
      return Right(categories);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch categories'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> getSingleProduct(int id) async {
    try {
      final data = await remoteDataSource.getSingleProduct(id);
      final product = ProductModel.fromJson(data);
      return Right(product);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch product'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> createProduct(Map<String, dynamic> data) async {
    try {
      final result = await remoteDataSource.createProduct(data);
      final product = ProductModel.fromJson(result);
      return Right(product);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to create product'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Product>> updateProduct(int id, Map<String, dynamic> data) async {
    try {
      final result = await remoteDataSource.updateProduct(id, data);
      final product = ProductModel.fromJson(result);
      return Right(product);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update product'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(int id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete product'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
