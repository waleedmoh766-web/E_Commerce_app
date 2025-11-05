import 'package:ecommerce_app/core/styling/app_assets.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import 'package:ecommerce_app/core/utils/storage_helper.dart';
import 'package:ecommerce_app/future/auth/splash_screen/splash_screen.dart'
    as animationController;
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    animation = CurvedAnimation(
      curve: Curves.easeOut,
      parent: animationController,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      waitAnimationAndNavegate();
    });
  }

  void waitAnimationAndNavegate() async {
    await Future.delayed(const Duration(seconds: 1, milliseconds: 500));
    final value = await sl<StorageHelper>().getToken();

    if (value != null && value.isNotEmpty) {
      context.pushReplacementNamed(AppRoutes.mainScreen);
    } else {
      context.pushReplacementNamed(AppRoutes.loginScreen);
    }
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: animation,
          child: Image.asset(
            AppAssets.shoddingLogo,
            width: 150.w,
            height: 150.h,
          ),
        ),
      ),
    );
  }
}
