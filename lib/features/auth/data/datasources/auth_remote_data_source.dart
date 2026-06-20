import 'package:ecommerce_app/core/services/api_endpoints.dart';
import 'package:ecommerce_app/core/services/dio_helper.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> register(Map<String, dynamic> data);
  Future<Map<String, dynamic>> getUserById(int id);
  Future<List<dynamic>> getAllUsers();
  Future<Map<String, dynamic>> updateUser(int id, Map<String, dynamic> data);
  Future<void> deleteUser(int id);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioHelper dioHelper;

  AuthRemoteDataSourceImpl({required this.dioHelper});

  @override
  Future<Map<String, dynamic>> register(Map<String, dynamic> data) async {
    final response = await dioHelper.postRequest(endPiont: ApiEndpoints.users, data: data);
    return response.data;
  }

  @override
  Future<Map<String, dynamic>> getUserById(int id) async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.singleUser(id));
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<List<dynamic>> getAllUsers() async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.users);
    return response.data as List<dynamic>;
  }

  @override
  Future<Map<String, dynamic>> updateUser(int id, Map<String, dynamic> data) async {
    final response = await dioHelper.putRequest(endPiont: ApiEndpoints.singleUser(id), data: data);
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<void> deleteUser(int id) async {
    await dioHelper.deleteRequest(endPiont: ApiEndpoints.singleUser(id));
  }
}
