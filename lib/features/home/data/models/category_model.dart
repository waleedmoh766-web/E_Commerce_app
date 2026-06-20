import 'package:ecommerce_app/features/home/domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel(super.name);

  factory CategoryModel.fromJson(String name) => CategoryModel(name);
}
