import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/usecases/create_product_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/delete_product_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/get_single_product_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/update_product_use_case.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_event.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetSingleProductUseCase _getSingleProductUseCase;
  final CreateProductUseCase _createProductUseCase;
  final UpdateProductUseCase _updateProductUseCase;
  final DeleteProductUseCase _deleteProductUseCase;

  ProductBloc({
    required GetSingleProductUseCase getSingleProductUseCase,
    required CreateProductUseCase createProductUseCase,
    required UpdateProductUseCase updateProductUseCase,
    required DeleteProductUseCase deleteProductUseCase,
  })  : _getSingleProductUseCase = getSingleProductUseCase,
        _createProductUseCase = createProductUseCase,
        _updateProductUseCase = updateProductUseCase,
        _deleteProductUseCase = deleteProductUseCase,
        super(const ProductState()) {
    on<SingleProductFetched>(_onSingleProductFetched);
    on<ProductCreated>(_onProductCreated);
    on<ProductUpdated>(_onProductUpdated);
    on<ProductDeleted>(_onProductDeleted);
  }

  Future<void> _onSingleProductFetched(
    SingleProductFetched event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getSingleProductUseCase(event.productId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (product) => emit(state.copyWith(isLoading: false, product: product)),
    );
  }

  Future<void> _onProductCreated(
    ProductCreated event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _createProductUseCase(event.data);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (product) => emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        product: product,
        successMessage: 'Product created successfully',
      )),
    );
  }

  Future<void> _onProductUpdated(
    ProductUpdated event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _updateProductUseCase(event.productId, event.data);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (product) => emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        product: product,
        successMessage: 'Product updated successfully',
      )),
    );
  }

  Future<void> _onProductDeleted(
    ProductDeleted event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _deleteProductUseCase(event.productId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (_) => emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        successMessage: 'Product deleted successfully',
      )),
    );
  }
}