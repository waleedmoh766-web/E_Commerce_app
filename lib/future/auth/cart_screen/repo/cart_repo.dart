import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/networking/api_endpoints.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';
import 'package:ecommerce_app/future/auth/cart_screen/models/cart_model.dart';
import 'package:ecommerce_app/future/auth/home_screen/models/products_model.dart';
import 'dart:developer';

class CartRepo {
  final DioHelper _dioHelper;
  CartRepo(this._dioHelper);
  Future<Either<String, CartModel>> getUserCart() async {
    try {
      final response = await _dioHelper.getRequest(
        endPiont: ApiEndpoints.carts + '/user/2',
      );
      if (response.statusCode == 200) {
        CartModel cartModel = CartModel.fromJson(response.data[0]);

        return Right(cartModel);
      } else {
        return Left('Erorr in Getting cart');
      }
    } catch (e) {
      log(e.toString());
      return Left(e.toString());
    }
  }

  Future<Either<String, CartModel>> addToCart({
    required String date,
    required int quantity,
    required ProductsModel product,
  }) async {
    try {
      final response = await _dioHelper.putRequest(
        endPiont: ApiEndpoints.carts + '/3',
        data: {
          'userId': 2,
          'date': date,
          'products': [
            {"productId": product.id, "quantity": quantity},
          ],
        },
      );
      if (response.statusCode == 200) {
        CartModel cartModel = CartModel.fromJson(response.data);
        return Right(cartModel);
      } else {
        return Left('Erorr in Getting cart');
      }
    } catch (e) {
      return Left(e.toString());
    }
  }
}
