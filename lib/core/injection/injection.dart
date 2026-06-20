import 'package:ecommerce_app/core/services/dio_helper.dart';
import 'package:ecommerce_app/core/services/storage_helper.dart';
import 'package:ecommerce_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:ecommerce_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/delete_user_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/get_all_users_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/get_user_by_id_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/update_user_use_case.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_bloc.dart';
import 'package:ecommerce_app/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:ecommerce_app/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/add_to_cart_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/delete_cart_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_all_carts_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_by_id_use_case.dart';
import 'package:ecommerce_app/features/cart/domain/usecases/get_cart_use_case.dart';
import 'package:ecommerce_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_app/features/home/data/datasources/home_remote_data_source.dart';
import 'package:ecommerce_app/features/home/data/repositories/home_repository_impl.dart';
import 'package:ecommerce_app/features/home/domain/repositories/home_repository.dart';
import 'package:ecommerce_app/features/home/domain/usecases/create_product_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/delete_product_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/get_categories_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/get_products_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/get_single_product_use_case.dart';
import 'package:ecommerce_app/features/home/domain/usecases/update_product_use_case.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> setupInjection() async {
  // Services
  sl.registerLazySingleton<DioHelper>(() => DioHelper());
  sl.registerLazySingleton<StorageHelper>(() => StorageHelper());

  // DataSources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dioHelper: sl()),
  );
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(dioHelper: sl()),
  );
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(dioHelper: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(remoteDataSource: sl()),
  );

  // Auth UseCases
  sl.registerLazySingleton(() => RegisterUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetAllUsersUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetUserByIdUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => UpdateUserUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => DeleteUserUseCase(sl<AuthRepository>()));

  // Home UseCases
  sl.registerLazySingleton(() => GetProductsUseCase(sl<HomeRepository>()));
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl<HomeRepository>()));
  sl.registerLazySingleton(() => GetSingleProductUseCase(sl<HomeRepository>()));
  sl.registerLazySingleton(() => CreateProductUseCase(sl<HomeRepository>()));
  sl.registerLazySingleton(() => UpdateProductUseCase(sl<HomeRepository>()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl<HomeRepository>()));

  // Cart UseCases
  sl.registerLazySingleton(() => GetAllCartsUseCase(sl<CartRepository>()));
  sl.registerLazySingleton(() => GetCartByIdUseCase(sl<CartRepository>()));
  sl.registerLazySingleton(() => GetCartUseCase(sl<CartRepository>()));
  sl.registerLazySingleton(() => AddToCartUseCase(sl<CartRepository>()));
  sl.registerLazySingleton(() => DeleteCartUseCase(sl<CartRepository>()));

  // BLoCs
  sl.registerFactory(() => AuthBloc(
    logoutUseCase: sl(),
    registerUseCase: sl(),
  ));
  sl.registerFactory(() => HomeBloc(getProductsUseCase: sl(), getCategoriesUseCase: sl()));
  sl.registerFactory(() => CartBloc(
    getCartUseCase: sl(),
    getAllCartsUseCase: sl(),
    getCartByIdUseCase: sl(),
    addToCartUseCase: sl(),
    deleteCartUseCase: sl(),
  ));
  sl.registerFactory(() => ProductBloc(
    getSingleProductUseCase: sl(),
    createProductUseCase: sl(),
    updateProductUseCase: sl(),
    deleteProductUseCase: sl(),
  ));
  sl.registerFactory(() => UserBloc(
    getAllUsersUseCase: sl(),
    getUserByIdUseCase: sl(),
    updateUserUseCase: sl(),
    deleteUserUseCase: sl(),
  ));
}
