import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/networking/api_endpoints.dart';

import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  Dio? dio; // ? instance of Dio

  DioHelper() {
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );

    dio!.interceptors.add(PrettyDioLogger());
  }

  getRequest({required String endPiont, Map<String, dynamic>? query}) async {
    try {
      Response response = await dio!.get(endPiont, queryParameters: query);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  postRequest({
    required String endPiont,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response response = await dio!.post(endPiont, data: data);
      return response;
    } catch (e) {
      rethrow; //? pass the exception for authRepo
    }
  }

  putRequest({
    required String endPiont,
    required Map<String, dynamic> data,
  }) async {
    try {
      final Response response = await dio!.put(endPiont, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
