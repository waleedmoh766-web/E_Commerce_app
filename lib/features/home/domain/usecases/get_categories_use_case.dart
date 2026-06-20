import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/entities/category.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';

class GetCategoriesUseCase {
  final HomeRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<Either<Failure, List<Category>>> call() async {
    return repository.getCategories();
  }
}
