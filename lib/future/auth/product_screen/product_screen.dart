import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/primay_button_widget.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:ecommerce_app/core/utils/animated_snack_bar.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cubit/cart_cubit.dart';
import 'package:ecommerce_app/future/auth/cart_screen/cubit/cart_state.dart';
import 'package:ecommerce_app/future/auth/home_screen/models/products_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductScreen extends StatelessWidget {
  final ProductsModel product;
  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Details'),
        centerTitle: true,
      ),

      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeightSpace(20),
                  Container(
                    width: 340.w,
                    height: 340.h,
                    child: Hero(
                      tag: 'Hero${product.title}',
                      child: CachedNetworkImage(imageUrl: product.image ?? ''),
                    ),
                  ),
                  HeightSpace(12),
                  Text(product.title ?? '', style: AppStyles.black16w500Style),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      WidthSpace(2),
                      product.rating != null
                          ? Text(
                              '${product.rating!.rate} /5',
                              style: AppStyles.black15BoldStyle.copyWith(
                                decoration: TextDecoration.underline,
                                fontSize: 15.sp,
                              ),
                            )
                          : const SizedBox.shrink(),
                      WidthSpace(2),
                      product.rating != null
                          ? Text(
                              ' ${product.rating!.count} Reviews',
                              style: AppStyles.grey12MediumStyle.copyWith(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ],
                  ),
                  const HeightSpace(10),
                  Text(
                    product.description ?? '',

                    style: AppStyles.grey12MediumStyle.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp,
                    ),
                  ),
                  const HeightSpace(150),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              color: Colors.white,
              width: MediaQuery.of(context).size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(),
                  HeightSpace(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Price',
                            style: AppStyles.grey12MediumStyle.copyWith(
                              fontSize: 16.sp,
                            ),
                          ),
                          HeightSpace(2),
                          Text(
                            '${product.price}',
                            style: AppStyles.black16w500Style.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 24.sp,
                            ),
                          ),
                        ],
                      ),
                      WidthSpace(14),
                      BlocConsumer<CartCubit, CartState>(
                        listener: (context, state) {
                          if (state is SuccessGitingCart) {
                            showAnimatedSnackBar(
                              context,
                              message: 'Product added to cart successfully',
                              type: AnimatedSnackBarType.success,
                            );
                          }
                        },
                        builder: (context, state) {
                          if (state is LodingCarts) {
                            return PrimayButtonWidget(
                              isLoding: true,

                              onPress: () {},
                              buttonText: 'Add to Cart',
                              width: 230.w,
                              height: 54.h,
                            );
                          }

                          return PrimayButtonWidget(
                            icon: Icon(
                              Icons.shopping_cart,
                              color: Colors.white,
                            ),
                            onPress: () {
                              context.read<CartCubit>().addingToCart(
                                product: product,
                                quantity: 1,
                              );
                            },
                            buttonText: 'Add to Cart',
                            width: 230.w,
                            height: 54.h,
                          );
                        },
                      ),
                    ],
                  ),
                  HeightSpace(30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
