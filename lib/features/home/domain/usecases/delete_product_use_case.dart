import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';

class DeleteProductUseCase {
  final HomeRepository repository;

  DeleteProductUseCase(this.repository);

  Future<Either<Failure, void>> call(int id) async {
    return repository.deleteProduct(id);
  }
}