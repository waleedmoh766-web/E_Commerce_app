import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/auth/models/login_response_model.dart';
import 'package:ecommerce_app/core/networking/api_endpoints.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import 'package:ecommerce_app/core/utils/storage_helper.dart';

class AuthRepo {
  final DioHelper _dioHelper;

  AuthRepo(this._dioHelper);

  Future<Either<String, LoginResponseModel>> login(
    String userName,
    String password,
  ) async {
    try {
      final response = await _dioHelper.postRequest(
        endPiont: ApiEndpoints.login,
        data: {"username": userName, "password": password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        LoginResponseModel loginResponseModel = LoginResponseModel.fromJson(
          response.data,
        );
        //  ! save token
        if (loginResponseModel.token != null) {
          await sl<StorageHelper>().saveToken(loginResponseModel.token!);

          return Right(loginResponseModel);
        } else {
          return Left('Token is null');
        }
      } else {
        return Left(response.toString());
      }
    } catch (error) {
      if (error is DioException) {
        return Left(error.response.toString());
      }
      return Left(error.toString());
    }
  }
}
