import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class GetUserByIdUseCase {
  final AuthRepository repository;

  GetUserByIdUseCase(this.repository);

  Future<Either<Failure, Map<String, dynamic>>> call(int id) async {
    return repository.getUserById(id);
  }
}