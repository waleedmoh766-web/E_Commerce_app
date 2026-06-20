import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/home/domain/entities/product.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/home_event.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/home_state.dart';
import 'package:ecommerce_app/features/home/presentation/widgets/category_item_widget.dart';
import 'package:ecommerce_app/features/home/presentation/widgets/product_item_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeBloc>()..add(const HomeInitialized()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  String selectedCategory = 'All';
  String searchQuery = '';
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    searchController.addListener(() {
      setState(() => searchQuery = searchController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Product> _filteredProducts(List<Product> products) {
    if (searchQuery.isEmpty) return products;
    return products.where((p) => p.title.toLowerCase().contains(searchQuery)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Discover', style: tt.displayLarge),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.add_box_outlined, color: cs.primary),
                      onPressed: () => context.push(AppRoutes.addProduct),
                      tooltip: 'Add Product',
                    ),
                    IconButton(
                      icon: Icon(Icons.receipt_long, color: cs.primary),
                      onPressed: () => context.push(AppRoutes.allCarts),
                      tooltip: 'All Carts',
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: searchController,
                    hintText: 'Search for clothes',
                    prefixIcon: Icons.search,
                  ),
                ),
                SizedBox(width: 8.w),
              ],
            ),
            SizedBox(height: 16.h),
            BlocBuilder<HomeBloc, HomeState>(
              buildWhen: (prev, curr) => prev.categories != curr.categories,
              builder: (context, state) {
                return SizedBox(
                  height: 40.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.categories.length,
                    separatorBuilder: (_, __) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final cat = state.categories[index];
                      return CategoryItemWidget(
                        categoryName: cat.name,
                        isSelected: selectedCategory == cat.name,
                        onTap: () {
                          setState(() {
                            selectedCategory = cat.name;
                          });
                          context.read<HomeBloc>().add(
                            ProductsFetched(
                              category: selectedCategory == 'All' ? null : selectedCategory,
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: BlocBuilder<HomeBloc, HomeState>(
                buildWhen: (prev, curr) =>
                    prev.isLoading != curr.isLoading ||
                    prev.products != curr.products ||
                    prev.errorMessage != curr.errorMessage,
                builder: (context, state) {
                  final products = _filteredProducts(state.products);

                  if (state.isLoading && state.products.isEmpty) {
                    return const AppLoading();
                  }

                  if (state.errorMessage != null && state.products.isEmpty) {
                    return AppError(
                      message: state.errorMessage!,
                      onRetry: () => context.read<HomeBloc>().add(const ProductsFetched()),
                    );
                  }

                  if (products.isEmpty) {
                    return AppEmptyState(
                      title: searchQuery.isNotEmpty ? 'No results' : 'No products',
                      subtitle: searchQuery.isNotEmpty
                          ? 'No products match "$searchQuery"'
                          : 'Check back later for new items',
                    );
                  }

                  return RefreshIndicator(
                    color: cs.primary,
                    onRefresh: () async {
                      selectedCategory = 'All';
                      searchQuery = '';
                      searchController.clear();
                      setState(() {});
                      context.read<HomeBloc>().add(const ProductsFetched());
                    },
                    child: AnimationLimiter(
                      child: GridView.builder(
                        itemCount: products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16.h,
                          crossAxisSpacing: 16.w,
                          childAspectRatio: 0.7,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: const Duration(milliseconds: 700),
                            child: SlideAnimation(
                              verticalOffset: 200,
                              child: FadeInAnimation(
                                child: ProductItemWidget(
                                  title: product.title,
                                  image: product.image,
                                  price: product.price.toStringAsFixed(2),
                                  onTap: () {
                                    context.push(
                                      AppRoutes.productDetail,
                                      extra: product,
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
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
