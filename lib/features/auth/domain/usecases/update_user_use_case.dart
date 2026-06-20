import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class UpdateUserUseCase {
  final AuthRepository repository;

  UpdateUserUseCase(this.repository);

  Future<Either<Failure, Map<String, dynamic>>> call(int id, Map<String, dynamic> data) async {
    return repository.updateUser(id, data);
  }
}