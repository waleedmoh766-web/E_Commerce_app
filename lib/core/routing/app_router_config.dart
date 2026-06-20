import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/core/routing/main_shell.dart';
import 'package:ecommerce_app/features/address/presentation/pages/address_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/edit_user_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/login_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/register_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/splash_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/user_detail_page.dart';
import 'package:ecommerce_app/features/auth/presentation/pages/users_list_page.dart';
import 'package:ecommerce_app/features/cart/presentation/pages/all_carts_page.dart';
import 'package:ecommerce_app/features/cart/presentation/pages/cart_detail_page.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/presentation/pages/add_product_page.dart';
import 'package:ecommerce_app/features/home/presentation/pages/edit_product_page.dart';
import 'package:ecommerce_app/features/home/presentation/pages/product_detail_page.dart';
import 'package:go_router/go_router.dart';
import 'package:go_transitions/go_transitions.dart';

class AppRouterConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        name: AppRoutes.splash,
        path: AppRoutes.splash,
        builder: (_, __) => const SplashPage(),
      ),
      GoRoute(
        name: AppRoutes.login,
        path: AppRoutes.login,
        builder: (_, __) => const LoginPage(),
      ),
      GoRoute(
        name: AppRoutes.register,
        path: AppRoutes.register,
        builder: (_, __) => const RegisterPage(),
      ),
      GoRoute(
        name: AppRoutes.main,
        path: AppRoutes.main,
        builder: (_, __) => const MainShell(),
      ),
      GoRoute(
        name: AppRoutes.productDetail,
        path: AppRoutes.productDetail,
        builder: (_, state) {
          final product = state.extra as Product?;
          final productId = int.tryParse(state.uri.queryParameters['id'] ?? '');
          return ProductDetailPage(product: product, productId: productId);
        },
      ),
      GoRoute(
        name: AppRoutes.addProduct,
        path: AppRoutes.addProduct,
        builder: (_, __) => const AddProductPage(),
      ),
      GoRoute(
        name: AppRoutes.editProduct,
        path: AppRoutes.editProduct,
        builder: (_, state) {
          final product = state.extra as Product;
          return EditProductPage(product: product);
        },
      ),
      GoRoute(
        name: AppRoutes.address,
        path: AppRoutes.address,
        builder: (_, __) => const AddressPage(),
        pageBuilder: GoTransitions.scale,
      ),
      GoRoute(
        name: AppRoutes.allCarts,
        path: AppRoutes.allCarts,
        builder: (_, __) => const AllCartsPage(),
      ),
      GoRoute(
        name: AppRoutes.cartDetail,
        path: AppRoutes.cartDetail,
        builder: (_, state) {
          final cartId = state.extra as int;
          return CartDetailPage(cartId: cartId);
        },
      ),
      GoRoute(
        name: AppRoutes.usersList,
        path: AppRoutes.usersList,
        builder: (_, __) => const UsersListPage(),
      ),
      GoRoute(
        name: AppRoutes.userDetail,
        path: AppRoutes.userDetail,
        builder: (_, state) {
          final userId = state.extra as int;
          return UserDetailPage(userId: userId);
        },
      ),
      GoRoute(
        name: AppRoutes.editUser,
        path: AppRoutes.editUser,
        builder: (_, state) {
          final userData = state.extra as Map<String, dynamic>;
          return EditUserPage(userData: userData);
        },
      ),
    ],
  );
}