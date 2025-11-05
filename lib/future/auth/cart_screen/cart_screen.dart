import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/loagin_widget.dart';
import 'package:ecommerce_app/core/styling/widgets/primay_button_widget.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cubit/cart_cubit.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cubit/cart_state.dart';
import 'package:ecommerce_app/future/auth/cart_screen/widget/cart_item_widget.dart';
import 'package:ecommerce_app/future/auth/cart_screen/widget/titile_price_widget.dart';
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Container(),
        backgroundColor: Colors.white,
        title: Text(
          'My Cart',
          style: AppStyles.primaryHeadLinesStyle.copyWith(fontSize: 23.sp),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is LodingCarts) {
            return LodingWidget();
          }
          if (state is SuccessGitingCart) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeightSpace(20),
                    ...state.cart.products!.map((p) {
                      return CartItemWidget(product: p);
                    }).toList(),
                    HeightSpace(20),
                    TitilePriceWidget(title: 'Sub-total', price: '\$ 5,870'),
                    TitilePriceWidget(title: 'VAT (%)', price: '\$ 0,00'),
                    TitilePriceWidget(title: 'Shipping fee', price: '\$ 80'),
                    HeightSpace(16),
                    Divider(),
                    HeightSpace(16),
                    TitilePriceWidget(title: 'Total', price: '\$ 6,650'),
                    HeightSpace(16),
                    PrimayButtonWidget(
                      tralingIcon: Icon(Icons.payment, color: Colors.white),
                      onPress: () {
                        context.pushReplacementNamed(AppRoutes.addressScreen);
                      },
                      buttonText: 'Go To Checkout',
                      // width: 230.w,
                      height: 54.h,
                    ),
                    HeightSpace(15),
                  ],
                ),
              ),
            );
          }
          return Container();
        },
      ),
    );
  }
}
