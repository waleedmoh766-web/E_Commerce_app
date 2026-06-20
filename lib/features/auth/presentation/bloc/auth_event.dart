import 'package:ecommerce_app/core/imports/packages_imports.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String userName;
  final String password;

  const LoginSubmitted({required this.userName, required this.password});

  @override
  List<Object?> get props => [userName, password];
}

class RegisterSubmitted extends AuthEvent {
  final String userName;
  final String password;
  final String email;

  const RegisterSubmitted({
    required this.userName,
    required this.password,
    required this.email,
  });

  @override
  List<Object?> get props => [userName, password, email];
}

class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}
