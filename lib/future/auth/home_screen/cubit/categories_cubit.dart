import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/categories_state.dart';
import 'package:ecommerce_app/future/auth/home_screen/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._homeRepo) : super(CategoriesInittal());

  final HomeRepo _homeRepo;

  void fetchCategories() async {
    emit(CategoriesLoding());

    final Either<String, List<String>> res = await _homeRepo.getCategories();

    res.fold(
      (error) {
        emit(CategoriesErorr(error));
      },
      (categories) {
        emit(CategoriesLoded(categories));
      },
    );
  }
}
