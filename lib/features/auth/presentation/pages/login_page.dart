import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_state.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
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
          child: BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (prev, curr) => prev.isLoading != curr.isLoading,
            builder: (context, state) {
              if (state.isLoading) return const AppLoading();

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 60.h),
                      Text('Login to your account', style: tt.displayLarge),
                      SizedBox(height: 8.h),
                      Text(
                        "It's great to see you again.",
                        style: tt.bodyMedium,
                      ),
                      SizedBox(height: 32.h),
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
                        controller: passwordController,
                        hintText: 'Enter Your Password',
                        labelText: 'Password',
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Enter your password';
                          if (value.length < 6) return 'Password must be at least 6 characters';
                          return null;
                        },
                      ),
                      SizedBox(height: 48.h),
                      AppButton(
                        label: 'Sign In',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<AuthBloc>().add(
                              LoginSubmitted(
                                userName: userNameController.text,
                                password: passwordController.text,
                              ),
                            );
                          }
                        },
                      ),
                      const Spacer(),
                      Center(
                        child: GestureDetector(
                          onTap: () => context.push(AppRoutes.register),
                          child: RichText(
                            text: TextSpan(
                              text: "Don't have an account? ",
                              style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                              children: [
                                TextSpan(
                                  text: 'Join',
                                  style: tt.titleSmall?.copyWith(
                                    color: cs.primary,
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
              );
            },
          ),
        ),
      ),
    );
  }
}
