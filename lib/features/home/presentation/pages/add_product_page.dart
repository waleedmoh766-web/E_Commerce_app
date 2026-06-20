import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_bloc.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_event.dart';
import 'package:ecommerce_app/features/home/presentation/bloc/product_management/product_state.dart';

class AddProductPage extends StatelessWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProductBloc>(),
      child: const _AddProductView(),
    );
  }
}

class _AddProductView extends StatefulWidget {
  const _AddProductView();

  @override
  State<_AddProductView> createState() => _AddProductViewState();
}

class _AddProductViewState extends State<_AddProductView> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController titleController;
  late TextEditingController priceController;
  late TextEditingController descriptionController;
  late TextEditingController categoryController;
  late TextEditingController imageController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    priceController = TextEditingController();
    descriptionController = TextEditingController();
    categoryController = TextEditingController();
    imageController = TextEditingController();
  }

  @override
  void dispose() {
    titleController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),
      body: BlocListener<ProductBloc, ProductState>(
        listenWhen: (prev, curr) =>
            prev.isSuccess != curr.isSuccess || prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.isSuccess) {
            context.showSnackBar(state.successMessage ?? 'Product added');
            context.pop(true);
          }
          if (state.errorMessage != null) {
            context.showErrorSnackBar(state.errorMessage!);
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New Product', style: tt.displayLarge),
                SizedBox(height: 24.h),
                AppTextField(
                  controller: titleController,
                  labelText: 'Title',
                  hintText: 'Enter product title',
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: priceController,
                  labelText: 'Price',
                  hintText: 'Enter price',
                  keyboardType: TextInputType.number,
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: descriptionController,
                  labelText: 'Description',
                  hintText: 'Enter description',
                  maxLines: 3,
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: categoryController,
                  labelText: 'Category',
                  hintText: 'e.g. electronics',
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: imageController,
                  labelText: 'Image URL',
                  hintText: 'https://example.com/image.jpg',
                ),
                SizedBox(height: 32.h),
                BlocBuilder<ProductBloc, ProductState>(
                  buildWhen: (prev, curr) => prev.isLoading != curr.isLoading,
                  builder: (context, state) {
                    return AppButton(
                      label: 'Create Product',
                      isLoading: state.isLoading,
                      onPressed: state.isLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                context.read<ProductBloc>().add(
                                  ProductCreated(data: {
                                    'title': titleController.text,
                                    'price': double.tryParse(priceController.text) ?? 0,
                                    'description': descriptionController.text,
                                    'category': categoryController.text,
                                    'image': imageController.text.isNotEmpty
                                        ? imageController.text
                                        : 'https://via.placeholder.com/150',
                                  }),
                                );
                              }
                            },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}