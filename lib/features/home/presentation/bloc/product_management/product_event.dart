import 'package:ecommerce_app/core/imports/packages_imports.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class SingleProductFetched extends ProductEvent {
  final int productId;

  const SingleProductFetched({required this.productId});

  @override
  List<Object?> get props => [productId];
}

class ProductCreated extends ProductEvent {
  final Map<String, dynamic> data;

  const ProductCreated({required this.data});

  @override
  List<Object?> get props => [data];
}

class ProductUpdated extends ProductEvent {
  final int productId;
  final Map<String, dynamic> data;

  const ProductUpdated({required this.productId, required this.data});

  @override
  List<Object?> get props => [productId, data];
}

class ProductDeleted extends ProductEvent {
  final int productId;

  const ProductDeleted({required this.productId});

  @override
  List<Object?> get props => [productId];
}