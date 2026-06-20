import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';

class GetProductsUseCase {
  final HomeRepository repository;

  GetProductsUseCase(this.repository);

  Future<Either<Failure, List<Product>>> call([String? category]) async {
    if (category != null && category != 'All') {
      return repository.getProductsByCategory(category);
    }
    return repository.getProducts();
  }
}
