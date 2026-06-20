import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/delete_user_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/get_all_users_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/get_user_by_id_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/update_user_use_case.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetAllUsersUseCase _getAllUsersUseCase;
  final GetUserByIdUseCase _getUserByIdUseCase;
  final UpdateUserUseCase _updateUserUseCase;
  final DeleteUserUseCase _deleteUserUseCase;

  UserBloc({
    required GetAllUsersUseCase getAllUsersUseCase,
    required GetUserByIdUseCase getUserByIdUseCase,
    required UpdateUserUseCase updateUserUseCase,
    required DeleteUserUseCase deleteUserUseCase,
  })  : _getAllUsersUseCase = getAllUsersUseCase,
        _getUserByIdUseCase = getUserByIdUseCase,
        _updateUserUseCase = updateUserUseCase,
        _deleteUserUseCase = deleteUserUseCase,
        super(const UserState()) {
    on<UsersListFetched>(_onUsersListFetched);
    on<UserByIdFetched>(_onUserByIdFetched);
    on<UserUpdated>(_onUserUpdated);
    on<UserDeleted>(_onUserDeleted);
  }

  Future<void> _onUsersListFetched(
    UsersListFetched event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getAllUsersUseCase();

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (users) => emit(state.copyWith(isLoading: false, users: users)),
    );
  }

  Future<void> _onUserByIdFetched(
    UserByIdFetched event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getUserByIdUseCase(event.userId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (user) => emit(state.copyWith(isLoading: false, user: user)),
    );
  }

  Future<void> _onUserUpdated(
    UserUpdated event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _updateUserUseCase(event.userId, event.data);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (user) => emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        user: user,
        successMessage: 'User updated successfully',
      )),
    );
  }

  Future<void> _onUserDeleted(
    UserDeleted event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _deleteUserUseCase(event.userId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (_) => emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        successMessage: 'User deleted successfully',
      )),
    );
  }
}