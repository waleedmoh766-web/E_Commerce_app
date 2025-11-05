import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:ecommerce_app/core/auth/cubit/auth_cubit.dart';
import 'package:ecommerce_app/core/auth/cubit/auth_state.dart';
import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/custom_text_field.dart';
import 'package:ecommerce_app/core/styling/widgets/loagin_widget.dart';

import 'package:ecommerce_app/core/styling/widgets/primay_button_widget.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart'
    show HeightSpace;
import 'package:ecommerce_app/core/utils/animated_snack_bar.dart';
import 'package:ecommerce_app/core/utils/service_locator.dart';
import 'package:ecommerce_app/core/utils/storage_helper.dart';

import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController password;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    password = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is ErorAuthState) {
              showAnimatedSnackBar(
                context,
                message: state.message,
                type: AnimatedSnackBarType.error,
              );
            }
            if (state is SuccessAuthState) {
              showAnimatedSnackBar(
                context,
                message: state.message,
                type: AnimatedSnackBarType.success,
              );
              // context.pushReplacementNamed(AppRoutes.mainScreen);
            }
          },
          builder: (context, state) {
            if (state is LoadingAuthState) {
              return Center(child: LodingWidget());
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeightSpace(20),
                    SizedBox(
                      width: 335.w,
                      child: Text(
                        "Login to your account   ",
                        style: AppStyles.primaryHeadLinesStyle,
                      ),
                    ),
                    const HeightSpace(8),
                    SizedBox(
                      width: 264.w,
                      child: Text(
                        'It’s great to see you again.',
                        style: AppStyles.subtitlesStyles,
                      ),
                    ),
                    const HeightSpace(24),
                    Text('User Name', style: AppStyles.black16w500Style),
                    const HeightSpace(5),
                    CustomTextField(
                      controller: userNameController,
                      hintText: "Enter Your User Name  ",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your User Name";
                        }
                        return null;
                      },
                    ),
                    const HeightSpace(16),
                    Text('Password', style: AppStyles.black16w500Style),
                    const HeightSpace(5),
                    CustomTextField(
                      hintText: "Enter Your Password",
                      controller: password,
                      suffixIcon: Icon(
                        Icons.remove_red_eye,
                        color: AppColors.greyColor,
                        size: 20.sp,
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Your Password";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 8 characters";
                        }
                        return null;
                      },
                    ),
                    const HeightSpace(55),
                    PrimayButtonWidget(
                      buttonText: "Sign In",
                      onPress: () {
                        if (formKey.currentState!.validate()) {
                          context.read<AuthCubit>().login(
                            userName: userNameController.text,
                            password: password.text,
                          );
                          context.pushReplacementNamed(AppRoutes.mainScreen);
                        }
                      },
                    ),
                    const Spacer(),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          context.pushNamed(AppRoutes.registerScreen);
                        },
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account? ",
                            style: AppStyles.subtitlesStyles.copyWith(
                              color: const Color(0xff808080),
                            ),
                            children: [
                              TextSpan(
                                text: "Join",
                                style: AppStyles.black15BoldStyle,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const HeightSpace(17),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
