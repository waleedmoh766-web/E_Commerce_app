import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/auth/cubit/auth_state.dart';
import 'package:ecommerce_app/core/auth/models/login_response_model.dart';
import 'package:ecommerce_app/core/auth/repo/auth_repo.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import 'package:ecommerce_app/core/utils/storage_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo) : super(AuthInitial());

  final AuthRepo _authRepo;

  //  ?? login function
  void login({required String userName, required String password}) async {
    emit(LoadingAuthState());

    final Either<String, LoginResponseModel> res = await _authRepo.login(
      userName,
      password,
    );
    res.fold(
      (error) {
        emit(ErorAuthState(error));
      },
      (right) {
        emit(SuccessAuthState('Login Successfully'));
      },
    );
  }

  void logout() {
    sl<StorageHelper>().removeToken();
  }
}
