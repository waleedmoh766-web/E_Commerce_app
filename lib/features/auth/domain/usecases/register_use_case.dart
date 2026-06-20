import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/domain/entities/user.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, User>> call(RegisterParams params) async {
    final data = {
      'username': params.userName,
      'password': params.password,
      'email': params.email,
    };
    return repository.register(data);
  }
}

class RegisterParams extends Equatable {
  final String userName;
  final String password;
  final String email;

  const RegisterParams({
    required this.userName,
    required this.password,
    required this.email,
  });

  @override
  List<Object?> get props => [userName, password, email];
}