import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/add_to_cart_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/delete_cart_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_all_carts_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_by_id_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_use_case.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartUseCase _getCartUseCase;
  final GetAllCartsUseCase _getAllCartsUseCase;
  final GetCartByIdUseCase _getCartByIdUseCase;
  final AddToCartUseCase _addToCartUseCase;
  final DeleteCartUseCase _deleteCartUseCase;

  static const int defaultUserId = 2;
  static const int defaultCartId = 3;

  CartBloc({
    required GetCartUseCase getCartUseCase,
    required GetAllCartsUseCase getAllCartsUseCase,
    required GetCartByIdUseCase getCartByIdUseCase,
    required AddToCartUseCase addToCartUseCase,
    required DeleteCartUseCase deleteCartUseCase,
  })  : _getCartUseCase = getCartUseCase,
        _getAllCartsUseCase = getAllCartsUseCase,
        _getCartByIdUseCase = getCartByIdUseCase,
        _addToCartUseCase = addToCartUseCase,
        _deleteCartUseCase = deleteCartUseCase,
        super(const CartState()) {
    on<CartFetched>(_onCartFetched);
    on<AllCartsFetched>(_onAllCartsFetched);
    on<CartByIdFetched>(_onCartByIdFetched);
    on<ProductAddedToCart>(_onProductAddedToCart);
    on<CartItemQuantityUpdated>(_onCartItemQuantityUpdated);
    on<CartItemRemoved>(_onCartItemRemoved);
    on<CartDeleted>(_onCartDeleted);
  }

  Future<void> _onCartFetched(
    CartFetched event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getCartUseCase(defaultUserId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (cart) => emit(state.copyWith(isLoading: false, cart: cart)),
    );
  }

  Future<void> _onAllCartsFetched(
    AllCartsFetched event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getAllCartsUseCase();

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (carts) {
        final userCart = carts.where((c) => c.userId == defaultUserId).toList();
        emit(state.copyWith(
          isLoading: false,
          allCarts: carts,
          cart: userCart.isNotEmpty ? userCart.first : null,
        ));
      },
    );
  }

  Future<void> _onCartByIdFetched(
    CartByIdFetched event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getCartByIdUseCase(event.cartId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (cart) => emit(state.copyWith(isLoading: false, cart: cart)),
    );
  }

  Future<void> _onProductAddedToCart(
    ProductAddedToCart event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _addToCartUseCase(
      AddToCartParams(
        userId: defaultUserId,
        productId: event.productId,
        quantity: event.quantity,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (cart) => emit(state.copyWith(
        isLoading: false,
        cart: cart,
        successMessage: 'Added to cart successfully',
      )),
    );
  }

  Future<void> _onCartItemQuantityUpdated(
    CartItemQuantityUpdated event,
    Emitter<CartState> emit,
  ) async {
    final result = await _addToCartUseCase(
      AddToCartParams(
        userId: event.userId,
        productId: event.productId,
        quantity: event.quantity,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(errorMessage: failure.message)),
      (cart) => emit(state.copyWith(cart: cart)),
    );
  }

  Future<void> _onCartItemRemoved(
    CartItemRemoved event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _addToCartUseCase(
      AddToCartParams(
        userId: event.userId,
        productId: event.productId,
        quantity: 0,
      ),
    );

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (cart) => emit(state.copyWith(
        isLoading: false,
        cart: cart,
        successMessage: 'Item removed from cart',
      )),
    );
  }

  Future<void> _onCartDeleted(
    CartDeleted event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _deleteCartUseCase(event.cartId);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, errorMessage: failure.message)),
      (_) => emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        successMessage: 'Cart deleted successfully',
      )),
    );
  }
}
