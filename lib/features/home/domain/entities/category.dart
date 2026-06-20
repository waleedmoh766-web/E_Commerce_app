import 'package:ecommerce_app/core/imports/packages_imports.dart';

class Category extends Equatable {
  final String name;
  const Category(this.name);

  @override
  List<Object?> get props => [name];
}
