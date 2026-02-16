import 'package:ecommerce_app/business_logic/cubit/cart_cubit.dart';
import 'package:ecommerce_app/business_logic/cubit/categories_cubit.dart';

abstract class CategoriesState {}

class CategoriesInittal extends CategoriesState {}

class CategoriesLoding extends CategoriesState {}

class CategoriesLoded extends CategoriesState {
  final List<String> categories;

  CategoriesLoded(this.categories);
}

class CategoriesErorr extends CategoriesState {
  final String error;
  CategoriesErorr(this.error);
}
