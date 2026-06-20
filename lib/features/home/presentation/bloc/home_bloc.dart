import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/usecases/get_categories_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/get_products_use_case.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/home_event.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetProductsUseCase _getProductsUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  HomeBloc({
    required GetProductsUseCase getProductsUseCase,
    required GetCategoriesUseCase getCategoriesUseCase,
  })  : _getProductsUseCase = getProductsUseCase,
        _getCategoriesUseCase = getCategoriesUseCase,
        super(const HomeState()) {
    on<HomeInitialized>(_onInitialized);
    on<ProductsFetched>(_onProductsFetched);
    on<CategoriesFetched>(_onCategoriesFetched);
  }

  Future<void> _onInitialized(
    HomeInitialized event,
    Emitter<HomeState> emit,
  ) async {
    add(const ProductsFetched());
    add(const CategoriesFetched());
  }

  Future<void> _onProductsFetched(
    ProductsFetched event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getProductsUseCase(event.category);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (products) => emit(state.copyWith(isLoading: false, products: products)),
    );
  }

  Future<void> _onCategoriesFetched(
    CategoriesFetched event,
    Emitter<HomeState> emit,
  ) async {
    final result = await _getCategoriesUseCase();

    result.fold(
      (failure) => null,
      (categories) => emit(state.copyWith(categories: categories)),
    );
  }
}
