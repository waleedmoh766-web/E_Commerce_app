import 'package:ecommerce_app/core/imports/packages_imports.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeInitialized extends HomeEvent {
  const HomeInitialized();
}

class ProductsFetched extends HomeEvent {
  final String? category;

  const ProductsFetched({this.category});

  @override
  List<Object?> get props => [category];
}

class CategoriesFetched extends HomeEvent {
  const CategoriesFetched();
}
