import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_state.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>(),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: BlocListener<AuthBloc, AuthState>(
          listenWhen: (prev, curr) =>
              prev.errorMessage != curr.errorMessage ||
              prev.isLoggedIn != curr.isLoggedIn,
          listener: (context, state) {
            if (state.errorMessage != null) {
              context.showErrorSnackBar(state.errorMessage!);
            }
            if (state.isLoggedIn) {
              context.go(AppRoutes.main);
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 60.h),
                  Text('Create an account', style: tt.displayLarge),
                  SizedBox(height: 8.h),
                  Text("Let's create your account.", style: tt.bodyMedium),
                  SizedBox(height: 24.h),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextField(
                            controller: userNameController,
                            hintText: 'Enter Your User Name',
                            labelText: 'User Name',
                            validator: (value) {
                              if (value == null || value.isEmpty) return 'Enter your user name';
                              return null;
                            },
                          ),
                          SizedBox(height: 16.h),
                        AppTextField(
                          controller: emailController,
                          hintText: 'Enter Your Email',
                          labelText: 'Email',
                          validator: (value) {
                            if (value == null || value.isEmpty) return 'Enter your email';
                            if (!value.contains('@')) return 'Enter a valid email';
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),
                          AppTextField(
                            controller: passwordController,
                            hintText: 'Enter Your Password',
                            labelText: 'Password',
                            isPassword: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) return 'Enter your password';
                              if (value.length < 8) return 'Password must be at least 8 characters';
                              return null;
                            },
                          ),
                          SizedBox(height: 16.h),
                          AppTextField(
                            controller: confirmPasswordController,
                            hintText: 'Confirm Your Password',
                            labelText: 'Confirm Password',
                            isPassword: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) return 'Confirm your password';
                              if (value != passwordController.text) return 'Passwords do not match';
                              return null;
                            },
                          ),
                          SizedBox(height: 40.h),
                          BlocBuilder<AuthBloc, AuthState>(
                            buildWhen: (prev, curr) => prev.isLoading != curr.isLoading,
                            builder: (context, state) {
                              return AppButton(
                                label: 'Create Account',
                                isLoading: state.isLoading,
                                onPressed: state.isLoading
                                    ? null
                                    : () {
                                        if (formKey.currentState!.validate()) {
                                          context.read<AuthBloc>().add(
                                            RegisterSubmitted(
                                              userName: userNameController.text,
                                              password: passwordController.text,
                                              email: emailController.text,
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
                  Center(
                    child: GestureDetector(
                      onTap: () => context.pop(),
                      child: RichText(
                        text: TextSpan(
                          text: 'Already have an account? ',
                          style: tt.bodyMedium?.copyWith(
                            color: context.theme.colorScheme.onSurfaceVariant,
                          ),
                          children: [
                            TextSpan(
                              text: 'Log In',
                              style: tt.titleSmall?.copyWith(
                                color: context.theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
