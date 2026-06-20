import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:ecommerce_app/features/auth/data/models/user_model.dart';
import 'package:ecommerce_app/features/auth/domain/entities/user.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, User>> register(Map<String, dynamic> data) async {
    try {
      final response = await remoteDataSource.register(data);
      final user = UserModel(
        token: response['id']?.toString() ?? '',
        userId: response['id'] ?? 0,
        username: response['username'] ?? data['username'] ?? '',
      );
      return Right(user);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Registration failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<dynamic>>> getAllUsers() async {
    try {
      final data = await remoteDataSource.getAllUsers();
      return Right(data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch users'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getUserById(int id) async {
    try {
      final data = await remoteDataSource.getUserById(id);
      return Right(data);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to fetch user'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> updateUser(int id, Map<String, dynamic> data) async {
    try {
      final result = await remoteDataSource.updateUser(id, data);
      return Right(result);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to update user'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUser(int id) async {
    try {
      await remoteDataSource.deleteUser(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Failed to delete user'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<void> logout() async {
    // Clear any local session data
  }
}
