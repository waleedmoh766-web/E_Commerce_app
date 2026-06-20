import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/entities/category.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, List<Product>>> getProductsByCategory(String categoryName);
  Future<Either<Failure, List<Category>>> getCategories();
  Future<Either<Failure, Product>> getSingleProduct(int id);
  Future<Either<Failure, Product>> createProduct(Map<String, dynamic> data);
  Future<Either<Failure, Product>> updateProduct(int id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteProduct(int id);
}
