import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/services/storage_helper.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LogoutUseCase _logoutUseCase;
  final RegisterUseCase _registerUseCase;

  AuthBloc({
    required LogoutUseCase logoutUseCase,
    required RegisterUseCase registerUseCase,
  })  : _logoutUseCase = logoutUseCase,
        _registerUseCase = registerUseCase,
        super(const AuthState()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    await Future.delayed(const Duration(milliseconds: 500));
    await sl<StorageHelper>().saveToken('local_token');
    emit(state.copyWith(
      isLoading: false,
      isLoggedIn: true,
      successMessage: 'Login successful',
    ));
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _registerUseCase(
      RegisterParams(
        userName: event.userName,
        password: event.password,
        email: event.email,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (user) async {
        await sl<StorageHelper>().saveToken(user.token);
        emit(state.copyWith(
          isLoading: false,
          isLoggedIn: true,
          user: user,
          successMessage: 'Registration successful',
        ));
      },
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await sl<StorageHelper>().removeToken();
    await _logoutUseCase();
    emit(const AuthState());
  }
}
