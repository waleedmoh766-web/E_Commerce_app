import 'package:ecommerce_app/core/styling/app_colors.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/custom_text_field.dart';
import 'package:ecommerce_app/core/styling/widgets/primay_button_widget.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart'
    show HeightSpace;
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController fullNameController;
  late TextEditingController confarmPassword;
  late TextEditingController password;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userNameController = TextEditingController();
    fullNameController = TextEditingController();
    confarmPassword = TextEditingController();
    password = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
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
                    " Create an account",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                ),
                const HeightSpace(8),
                SizedBox(
                  width: 264.w,
                  child: Text(
                    'Let’s create your account.',
                    style: AppStyles.subtitlesStyles,
                  ),
                ),
                const HeightSpace(24),
                Text('User  Name', style: AppStyles.black16w500Style),
                const HeightSpace(5),
                CustomTextField(
                  // controller: userNameController,
                  hintText: "Enter Your User Name",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your User Name";
                    }
                    return null;
                  },
                ),
                const HeightSpace(16),

                Text('Full Name', style: AppStyles.black16w500Style),
                const HeightSpace(5),
                CustomTextField(
                  controller: fullNameController,
                  hintText: "Enter Your Full Name",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your Full Name";
                    }
                    return null;
                  },
                ),
                const HeightSpace(16),

                Text('Password', style: AppStyles.black16w500Style),
                const HeightSpace(5),
                CustomTextField(
                  hintText: " Enter Your Password",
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
                    if (value.length < 8) {
                      return "Password must be at least 8 characters";
                    }
                    return null;
                  },
                ),
                const HeightSpace(22),

                Text('Confirm Password', style: AppStyles.black16w500Style),
                const HeightSpace(5),
                CustomTextField(
                  hintText: " Enter Your Password",
                  controller: confarmPassword,
                  suffixIcon: Icon(
                    Icons.remove_red_eye,
                    color: AppColors.greyColor,
                    size: 20.sp,
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter Your Password";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 8 characters";
                    }
                    return null;
                  },
                ),

                const HeightSpace(45),
                PrimayButtonWidget(
                  buttonText: "Create Account",
                  onPress: () {
                    context.pushNamed(AppRoutes.mainScreen);
                  },
                ),
                const Spacer(),

                Center(
                  child: InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account?",
                        style: AppStyles.subtitlesStyles.copyWith(
                          color: Color(0xff808080),
                        ),
                        children: [
                          TextSpan(
                            text: "  Log In",
                            style: AppStyles.black15BoldStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
