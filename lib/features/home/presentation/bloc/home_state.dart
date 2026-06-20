import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/home/domain/entities/category.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';

class HomeState extends Equatable {
  final List<Product> products;
  final List<Category> categories;
  final bool isLoading;
  final String? errorMessage;

  const HomeState({
    this.products = const [],
    this.categories = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  HomeState copyWith({
    List<Product>? products,
    List<Category>? categories,
    bool? isLoading,
    String? errorMessage,
  }) =>
      HomeState(
        products: products ?? this.products,
        categories: categories ?? this.categories,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [products, categories, isLoading, errorMessage];
}
