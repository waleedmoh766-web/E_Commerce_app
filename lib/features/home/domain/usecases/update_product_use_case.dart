import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';

class UpdateProductUseCase {
  final HomeRepository repository;

  UpdateProductUseCase(this.repository);

  Future<Either<Failure, Product>> call(int id, Map<String, dynamic> data) async {
    return repository.updateProduct(id, data);
  }
}