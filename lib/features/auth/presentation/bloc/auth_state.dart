import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/domain/entities/user.dart';

class AuthState extends Equatable {
  final bool isLoading;
  final bool isLoggedIn;
  final User? user;
  final String? errorMessage;
  final String? successMessage;

  const AuthState({
    this.isLoading = false,
    this.isLoggedIn = false,
    this.user,
    this.errorMessage,
    this.successMessage,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isLoggedIn,
    User? user,
    String? errorMessage,
    String? successMessage,
  }) =>
      AuthState(
        isLoading: isLoading ?? this.isLoading,
        isLoggedIn: isLoggedIn ?? this.isLoggedIn,
        user: user ?? this.user,
        errorMessage: errorMessage ?? this.errorMessage,
        successMessage: successMessage ?? this.successMessage,
      );

  @override
  List<Object?> get props => [isLoading, isLoggedIn, user, errorMessage, successMessage];
}
