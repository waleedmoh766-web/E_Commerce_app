import 'package:ecommerce_app/future/auth/home_screen/models/products_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ecommerce_app/future/auth/cart_screen/repo/cart_repo.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepo _cartRepo;
  CartCubit(this._cartRepo) : super(CartInitial());
  fechCarts() async {
    emit(LodingCarts());
    final res = await _cartRepo.getUserCart();
    res.fold(
      (error) {
        emit(ErrorGitingCart(error));
      },
      (cart) {
        emit(SuccessGitingCart(cart));
      },
    );
  }

  addingToCart({required ProductsModel product, required int quantity}) async {
    emit(LodingCarts());
    DateTime dateTime = DateTime.now();
    final res = await _cartRepo.addToCart(
      date: dateTime.toString(),
      quantity: quantity,
      product: product,
    );
    res.fold(
      (error) {
        emit(ErrorGitingCart(error));
      },
      (cart) {
        emit(SuccessGitingCart(cart));
      },
    );
  }
}
