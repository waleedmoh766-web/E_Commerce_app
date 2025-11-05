import 'package:ecommerce_app/core/auth/cubit/auth_cubit.dart';
import 'package:ecommerce_app/core/auth/repo/auth_repo.dart';
import 'package:ecommerce_app/core/networking/dio_helper.dart';
import 'package:ecommerce_app/core/utils/storage_helper.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cubit/cart_cubit.dart';
import 'package:ecommerce_app/future/auth/cart_screen/repo/cart_repo.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/categories_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/products_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/repo/home_repo.dart';
import 'package:get_it/get_it.dart';

GetIt sl = GetIt.instance;

void setupServiceLocator() {
  DioHelper dio = DioHelper();

  sl.registerSingleton<DioHelper>(dio);
  // ? Storge Helper
  sl.registerLazySingleton(() => StorageHelper());

  // ? Repos
  sl.registerLazySingleton(() => AuthRepo(sl<DioHelper>()));
  sl.registerLazySingleton(() => HomeRepo(sl<DioHelper>()));
  sl.registerLazySingleton(() => CartRepo(sl<DioHelper>()));
  // ? Cubit
  sl.registerFactory(() => AuthCubit(sl<AuthRepo>()));
  sl.registerFactory(() => ProductsCubit(sl<HomeRepo>()));
  sl.registerFactory(() => CategoriesCubit(sl<HomeRepo>()));
  sl.registerFactory(() => CartCubit(sl<CartRepo>()));
}
