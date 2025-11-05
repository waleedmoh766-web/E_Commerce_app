import 'package:dartz/dartz.dart';

import 'package:ecommerce_app/core/networking/api_endpoints.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';
import 'package:ecommerce_app/future/auth/home_screen/models/categoryes_model.dart';
import 'package:ecommerce_app/future/auth/home_screen/models/products_model.dart';

class HomeRepo {
  final DioHelper _dioHelper;
  HomeRepo(this._dioHelper);

  Future<Either<String, List<ProductsModel>>> getProducts() async {
    try {
      final response = await _dioHelper.getRequest(
        endPiont: ApiEndpoints.products,
      );
      if (response.statusCode == 200) {
        List<ProductsModel> products = productsModelFromJson(response.data);
        return Right(products);
      } else {
        return Left('Error');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  // ? 2 methed for getProductsCategories
  Future<Either<String, List<ProductsModel>>> getProductsCategories(
    String catName,
  ) async {
    try {
      final response = await _dioHelper.getRequest(
        endPiont:
            '${ApiEndpoints.products}/${ApiEndpoints.catProducts}/$catName',

        // '${ApiEndpoints.products}/${ApiEndpoints.catProducts}/$catName',
      );
      if (response.statusCode == 200) {
        List<ProductsModel> products = productsModelFromJson(response.data);
        return Right(products);
      } else {
        return Left('Error');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<String>>> getCategories() async {
    try {
      final response = await _dioHelper.getRequest(
        endPiont: ApiEndpoints.categories,
      );
      if (response.statusCode == 200) {
        List<String> categories = categorysModelFromJson(response.data);
        categories.insert(0, 'All');
        return Right(categories);
      } else {
        return Left('Error');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
