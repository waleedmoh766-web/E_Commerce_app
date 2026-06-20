import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';

class CreateProductUseCase {
  final HomeRepository repository;

  CreateProductUseCase(this.repository);

  Future<Either<Failure, Product>> call(Map<String, dynamic> data) async {
    return repository.createProduct(data);
  }
}