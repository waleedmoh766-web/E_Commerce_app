import 'package:ecommerce_app/business_logic/cubit/auth_cubit.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import 'package:ecommerce_app/presention/auth/address/addres_screen.dart';
import 'package:ecommerce_app/business_logic/cubit/cart_cubit.dart';
import 'package:ecommerce_app/data/models/products_model.dart';
import 'package:ecommerce_app/presention/auth/login_screen/widget/login_screen.dart';
import 'package:ecommerce_app/presention/auth/main_screen/main_screen.dart';
import 'package:ecommerce_app/presention/auth/product_screen/product_screen.dart';
import 'package:ecommerce_app/presention/auth/login_screen/register_screen.dart';
import 'package:ecommerce_app/presention/auth/splash_screen/splash_screen.dart';
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:go_transitions/go_transitions.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splashScreen,
    routes: [
      GoRoute(
        name: AppRoutes.splashScreen,
        path: AppRoutes.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        name: AppRoutes.loginScreen,
        path: AppRoutes.loginScreen,
        builder: (context, state) =>
            BlocProvider(create: (context) => sl<AuthCubit>(), child: (LoginScreen())),
      ),
      GoRoute(
        name: AppRoutes.registerScreen,
        path: AppRoutes.registerScreen,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        name: AppRoutes.mainScreen,
        path: AppRoutes.mainScreen,
        builder: (context, state) =>
            BlocProvider(create: (context) => sl<CartCubit>(), child: const MainScreen()),
      ),
      GoRoute(
        name: AppRoutes.productScreen,
        path: AppRoutes.productScreen,
        builder: (context, state) {
          ProductsModel product = state.extra as ProductsModel;
          return BlocProvider(
            create: (context) => sl<CartCubit>(),
            child: ProductScreen(product: product),
          );
        },
      ),
      GoRoute(
        name: AppRoutes.addressScreen,
        path: AppRoutes.addressScreen,
        builder: (context, state) => const AddresScreen(),
        pageBuilder: GoTransitions.scale,
        //dialog
      ),
    ],
  );
}
