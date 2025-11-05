import 'package:ecommerce_app/future/auth/home_screen/cubit/products_state_.dart';
import 'package:ecommerce_app/future/auth/home_screen/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsCubit extends Cubit<ProductState> {
  ProductsCubit(this._homeRepo) : super(ProductInitial());

  final HomeRepo _homeRepo;
  void fetchProducts() async {
    emit(ProductLoding());
    final res = await _homeRepo.getProducts();
    res.fold(
      (error) {
        emit(ProductErorr(error));
      },
      (right) {
        emit(ProductLoded(right));
      },
    );
  }

  //  ?
  void fetchProductsCategories(String catName) async {
    emit(ProductLoding());
    final res = await _homeRepo.getProducts();
    res.fold(
      (error) {
        emit(ProductErorr(error));
      },
      (right) {
        emit(ProductLoded(right));
      },
    );
  }
}
