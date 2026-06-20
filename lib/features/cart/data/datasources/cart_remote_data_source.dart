import 'package:ecommerce_app/core/services/api_endpoints.dart';
import 'package:ecommerce_app/core/services/dio_helper.dart';

abstract class CartRemoteDataSource {
  Future<List<dynamic>> getAllCarts();
  Future<Map<String, dynamic>> getCartById(int id);
  Future<Map<String, dynamic>> getUserCart(int userId);
  Future<Map<String, dynamic>> createCart(Map<String, dynamic> data);
  Future<Map<String, dynamic>> updateCart(int id, Map<String, dynamic> data);
  Future<void> deleteCart(int id);
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final DioHelper dioHelper;

  CartRemoteDataSourceImpl({required this.dioHelper});

  @override
  Future<List<dynamic>> getAllCarts() async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.carts);
    return response.data as List<dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getCartById(int id) async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.singleCart(id));
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getUserCart(int userId) async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.userCarts(userId));
    final data = response.data as List<dynamic>;
    return data.isNotEmpty ? data[0] as Map<String, dynamic> : <String, dynamic>{};
  }

  @override
  Future<Map<String, dynamic>> createCart(Map<String, dynamic> data) async {
    final response = await dioHelper.postRequest(endPiont: ApiEndpoints.carts, data: data);
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> updateCart(int id, Map<String, dynamic> data) async {
    final response = await dioHelper.putRequest(endPiont: ApiEndpoints.singleCart(id), data: data);
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<void> deleteCart(int id) async {
    await dioHelper.deleteRequest(endPiont: ApiEndpoints.singleCart(id));
  }
}
