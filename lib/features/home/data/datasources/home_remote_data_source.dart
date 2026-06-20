import 'package:ecommerce_app/core/services/api_endpoints.dart';
import 'package:ecommerce_app/core/services/dio_helper.dart';

abstract class HomeRemoteDataSource {
  Future<List<dynamic>> getProducts();
  Future<List<dynamic>> getProductsByCategory(String categoryName);
  Future<List<dynamic>> getCategories();
  Future<Map<String, dynamic>> getSingleProduct(int id);
  Future<Map<String, dynamic>> createProduct(Map<String, dynamic> data);
  Future<Map<String, dynamic>> updateProduct(int id, Map<String, dynamic> data);
  Future<void> deleteProduct(int id);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final DioHelper dioHelper;

  HomeRemoteDataSourceImpl({required this.dioHelper});

  @override
  Future<List<dynamic>> getProducts() async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.products);
    return response.data as List<dynamic>;
  }

  @override
  Future<List<dynamic>> getProductsByCategory(String categoryName) async {
    final response = await dioHelper.getRequest(
      endPiont: '${ApiEndpoints.products}/${ApiEndpoints.catProducts}/$categoryName',
    );
    return response.data as List<dynamic>;
  }

  @override
  Future<List<dynamic>> getCategories() async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.categories);
    return response.data as List<dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getSingleProduct(int id) async {
    final response = await dioHelper.getRequest(endPiont: ApiEndpoints.singleProduct(id));
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> createProduct(Map<String, dynamic> data) async {
    final response = await dioHelper.postRequest(endPiont: ApiEndpoints.products, data: data);
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> updateProduct(int id, Map<String, dynamic> data) async {
    final response = await dioHelper.putRequest(endPiont: ApiEndpoints.singleProduct(id), data: data);
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<void> deleteProduct(int id) async {
    await dioHelper.deleteRequest(endPiont: ApiEndpoints.singleProduct(id));
  }
}
