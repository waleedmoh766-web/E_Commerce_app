import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> register(Map<String, dynamic> data);
  Future<Either<Failure, List<dynamic>>> getAllUsers();
  Future<Either<Failure, Map<String, dynamic>>> getUserById(int id);
  Future<Either<Failure, Map<String, dynamic>>> updateUser(int id, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteUser(int id);
  Future<void> logout();
}
