import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_state.dart';

class EditUserPage extends StatelessWidget {
  final Map<String, dynamic> userData;

  const EditUserPage({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<UserBloc>(),
      child: _EditUserView(userData: userData),
    );
  }
}

class _EditUserView extends StatefulWidget {
  final Map<String, dynamic> userData;

  const _EditUserView({required this.userData});

  @override
  State<_EditUserView> createState() => _EditUserViewState();
}

class _EditUserViewState extends State<_EditUserView> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController usernameController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.userData['email'] ?? '');
    usernameController = TextEditingController(text: widget.userData['username'] ?? '');
    passwordController = TextEditingController(text: widget.userData['password'] ?? '');
  }

  @override
  void dispose() {
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit User')),
      body: BlocListener<UserBloc, UserState>(
        listenWhen: (prev, curr) =>
            prev.isSuccess != curr.isSuccess || prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.isSuccess) {
            context.showSnackBar(state.successMessage ?? 'User updated');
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
                Text('Edit User', style: tt.displayLarge),
                SizedBox(height: 24.h),
                AppTextField(
                  controller: usernameController,
                  labelText: 'Username',
                  hintText: 'Enter username',
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: emailController,
                  labelText: 'Email',
                  hintText: 'Enter email',
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                SizedBox(height: 16.h),
                AppTextField(
                  controller: passwordController,
                  labelText: 'Password',
                  hintText: 'Enter password',
                  isPassword: true,
                ),
                SizedBox(height: 32.h),
                BlocBuilder<UserBloc, UserState>(
                  buildWhen: (prev, curr) => prev.isLoading != curr.isLoading,
                  builder: (context, state) {
                    return AppButton(
                      label: 'Save Changes',
                      isLoading: state.isLoading,
                      onPressed: state.isLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                final userId = widget.userData['id'] ?? 0;
                                context.read<UserBloc>().add(
                                  UserUpdated(
                                    userId: userId as int,
                                    data: {
                                      'email': emailController.text,
                                      'username': usernameController.text,
                                      'password': passwordController.text,
                                    },
                                  ),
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