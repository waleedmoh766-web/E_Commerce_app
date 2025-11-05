import 'package:ecommerce_app/future/auth/home_screen/models/products_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoding extends ProductState {}

class ProductLoded extends ProductState {
  List<ProductsModel> products;
  ProductLoded(this.products);
}

class ProductErorr extends ProductState {
  final String message;
  ProductErorr(this.message);
}
