import 'package:ecommerce_app/core/imports/packages_imports.dart';

class UserState extends Equatable {
  final List<dynamic> users;
  final Map<String, dynamic>? user;
  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;
  final String? successMessage;

  const UserState({
    this.users = const [],
    this.user,
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
    this.successMessage,
  });

  UserState copyWith({
    List<dynamic>? users,
    Map<String, dynamic>? user,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
    String? successMessage,
  }) =>
      UserState(
        users: users ?? this.users,
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        isSuccess: isSuccess ?? this.isSuccess,
        errorMessage: errorMessage ?? this.errorMessage,
        successMessage: successMessage ?? this.successMessage,
      );

  @override
  List<Object?> get props => [users, user, isLoading, isSuccess, errorMessage, successMessage];
}