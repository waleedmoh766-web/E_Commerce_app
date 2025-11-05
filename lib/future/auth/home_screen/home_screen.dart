import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/custom_text_field.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/categories_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/categories_state.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/products_cubit.dart';
import 'package:ecommerce_app/future/auth/home_screen/cubit/products_state_.dart';
import 'package:ecommerce_app/future/auth/home_screen/models/products_model.dart';
import 'package:ecommerce_app/future/auth/home_screen/widgets/catogery_item_widget.dart';
import 'package:ecommerce_app/future/auth/home_screen/widgets/product_item_widget.dart';
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCat = 'All';
  @override
  void initState() {
    context.read<ProductsCubit>().fetchProducts();
    context.read<CategoriesCubit>().fetchCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeightSpace(20),
            Text('Discover ', style: AppStyles.primaryHeadLinesStyle),
            const HeightSpace(16),
            Row(
              children: [
                CustomTextField(width: 266.w, hintText: 'Serch for clothes'),
                WidthSpace(8.w),
                InkWell(
                  onTap: () {},
                  child: Container(
                    width: 50.w,
                    height: 52.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(13.r),
                      color: AppColors.primaryColor,
                    ),
                    child: Icon(Icons.search, color: Colors.white),
                  ),
                ),
              ],
            ),
            const HeightSpace(16),
            BlocBuilder<CategoriesCubit, CategoriesState>(
              builder: (context, state) {
                if (state is CategoriesLoded) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: state.categories.map((cat) {
                        return CatogeryItemWidget(
                          catogeryName: cat,
                          isSelected: selectedCat == cat ? true : false,
                          onPress: () {
                            setState(() {
                              selectedCat = cat;
                              if (selectedCat == 'All') {
                                context.read<ProductsCubit>().fetchProducts();
                              } else {
                                context
                                    .read<ProductsCubit>()
                                    .fetchProductsCategories(cat);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  );
                }
                return SizedBox.shrink();
              },
            ),
            HeightSpace(16),
            Expanded(
              child: BlocBuilder<ProductsCubit, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoding) {
                    return Expanded(
                      child: Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: GridView.builder(
                          itemCount: 6,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 17.sp,
                                crossAxisSpacing: 17.sp,
                                childAspectRatio: 0.7,
                              ),
                          itemBuilder: (context, index) {
                            return Container(
                              height: 120.h,
                              width: 150.w,
                              decoration: BoxDecoration(
                                color: Colors.pink,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }
                  if (state is ProductLoded) {
                    List<ProductsModel> products = state.products;
                    return RefreshIndicator(
                      color: AppColors.primaryColor,
                      backgroundColor: Colors.white,
                      onRefresh: () async {
                        selectedCat = 'All';
                        setState(() {});
                        context.read<ProductsCubit>().fetchProducts();
                      },

                      child: AnimationLimiter(
                        child: GridView.builder(
                          itemCount: products.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 17.sp,
                                crossAxisSpacing: 17.sp,
                                childAspectRatio: 0.7,
                              ),
                          itemBuilder: (context, index) {
                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: Duration(milliseconds: 700),
                              child: SlideAnimation(
                                verticalOffset: 200.0,
                                child: FadeInAnimation(
                                  child: ProductItemWidget(
                                    title: products[index].title ?? '',
                                    image: products[index].image ?? '',
                                    price: products[index].price.toString(),
                                    onTap: () {
                                      GoRouter.of(context).pushNamed(
                                        AppRoutes.productScreen,
                                        extra: products[index],
                                      );
                                    },
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }
                  return Center(child: Text('there is no products'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
