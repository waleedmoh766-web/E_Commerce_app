import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:ecommerce_app/core/services/api_endpoints.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class RetryInterceptor extends Interceptor {
  final Dio _dio;
  final int maxRetries;
  final Duration baseDelay;

  RetryInterceptor(
    this._dio, {
    this.maxRetries = 3,
    this.baseDelay = const Duration(seconds: 1),
  });

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (!_isRetryable(err)) return handler.next(err);

    final retries = err.requestOptions.extra['retryCount'] as int? ?? 0;
    if (retries >= maxRetries) return handler.next(err);

    await Future.delayed(baseDelay * (retries + 1));

    final options = err.requestOptions.copyWith(
      extra: {...err.requestOptions.extra, 'retryCount': retries + 1},
    );

    try {
      final response = await _dio.fetch<void>(options);
      return handler.resolve(response);
    } catch (_) {
      return handler.next(err);
    }
  }

  bool _isRetryable(DioException err) {
    return err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionTimeout;
  }
}

class DioHelper {
  static final DioHelper _instance = DioHelper._internal();
  factory DioHelper() => _instance;

  late final Dio dio;

  DioHelper._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'User-Agent': 'QuickShop/1.0',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Connection': 'keep-alive',
        },
      ),
    );

    dio.httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        final client = HttpClient();
        client.userAgent = 'QuickShop/1.0';
        client.idleTimeout = const Duration(seconds: 10);
        client.connectionTimeout = const Duration(seconds: 10);
        return client;
      },
    );

    dio.interceptors.addAll([
      RetryInterceptor(dio, maxRetries: 3),
      PrettyDioLogger(),
    ]);
  }

  Future<Response> getRequest({
    required String endPiont,
    Map<String, dynamic>? query,
  }) async {
    try {
      return await dio.get(endPiont, queryParameters: query);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> postRequest({
    required String endPiont,
    required Map<String, dynamic> data,
  }) async {
    try {
      return await dio.post(endPiont, data: data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> putRequest({
    required String endPiont,
    required Map<String, dynamic> data,
  }) async {
    try {
      return await dio.put(endPiont, data: data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> deleteRequest({
    required String endPiont,
  }) async {
    try {
      return await dio.delete(endPiont);
    } catch (e) {
      rethrow;
    }
  }
}
