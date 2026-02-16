abstract class AuthState {}

class AuthInitial extends AuthState {}

class LoadingAuthState extends AuthState {}

class SuccessAuthState extends AuthState {
  final String message;

  SuccessAuthState(this.message);
}

class ErorAuthState extends AuthState {
  final String message;

  ErorAuthState(this.message);
}
