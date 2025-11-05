import 'package:ecommerce_app/core/auth/cubit/auth_cubit.dart';
import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import 'package:ecommerce_app/future/auth/accounts_screen/accounts_screen.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cart_screen.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cubit/cart_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/categories_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/products_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  List<Widget> screens = [
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ProductsCubit>()),
        BlocProvider(create: (context) => sl<CategoriesCubit>()),
      ],

      child: HomeScreen(),
    ),
    CartScreen(),
    BlocProvider(create: (context) => sl<AuthCubit>(), child: AccountsScreen()),

    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.yellow,
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.green,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: screens[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          unselectedItemColor: Colors.grey,
          elevation: 1,
          selectedItemColor: AppColors.primaryColor,
          currentIndex: currentIndex,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
            if (value == 1) {
              context.read<CartCubit>().fechCarts();
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30.sp),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.credit_card, size: 30.sp),
              label: "Cart",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 30.sp),
              label: "Account",
            ),
          ],
        ),
      ),
    );
  }
}
