import 'package:ecommerce_app/core/auth/cubit/auth_cubit.dart';
import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/primay_button_widget.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:ecommerce_app/future/auth/accounts_screen/widgets/account_item_widget.dart';
import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AccountsScreen extends StatelessWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Container(),
        backgroundColor: Colors.white,
        title: Text(
          'Account',
          style: AppStyles.primaryHeadLinesStyle.copyWith(fontSize: 23.sp),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeightSpace(10),
            Divider(color: Color(0xffE6E6E6), thickness: 1),
            HeightSpace(20),
            AccountItemWidget(
              title: ' My Orders',
              iconPath: Icon(
                Icons.add_box_outlined,
                color: Color(0xff3669C9),
                size: 22.sp,
              ),
              onTap: () {
                context.pushNamed(AppRoutes.addressScreen);
              },
            ),

            HeightSpace(20),

            Divider(color: Color(0xffE6E6E6), thickness: 8),
            HeightSpace(20),
            AccountItemWidget(
              title: ' My Details',
              iconPath: Icon(
                Icons.person_2_outlined,
                color: Color(0xff3669C9),
                size: 22.sp,
              ),
              onTap: () {
                context.pushNamed(AppRoutes.addressScreen);
              },
            ),
            HeightSpace(20),
            Divider(color: Color(0xffE6E6E6)),
            HeightSpace(20),
            AccountItemWidget(
              title: 'Address Book',
              iconPath: Icon(
                Icons.home_outlined,
                color: Color(0xff3669C9),
                size: 22.sp,
              ),
              onTap: () {
                context.pushNamed(AppRoutes.addressScreen);
              },
            ),
            HeightSpace(20),
            Divider(color: Color(0xffE6E6E6)),
            HeightSpace(20),
            AccountItemWidget(
              title: 'FAQs ',
              iconPath: Icon(
                Icons.question_mark_outlined,
                color: Color(0xff3669C9),
                size: 22.sp,
              ),
              onTap: () {
                context.pushNamed(AppRoutes.addressScreen);
              },
            ),
            HeightSpace(20),
            Divider(color: Color(0xffE6E6E6)),
            HeightSpace(20),
            AccountItemWidget(
              title: ' Help Center',

              iconPath: Icon(
                Icons.headphones_outlined,
                color: Color(0xff3669C9),
                size: 22.sp,
              ),
              onTap: () {
                context.pushNamed(AppRoutes.addressScreen);
              },
            ),

            HeightSpace(20),
            Divider(color: Color(0xffE6E6E6), thickness: 8),
            Spacer(),
            InkWell(
              onTap: () {
                showLogutDialog(context);
              },
              child: Row(
                children: [
                  Icon(
                    Icons.logout_outlined,
                    color: Colors.redAccent,
                    size: 22,
                  ),
                  WidthSpace(10),
                  Text(
                    'Logout',
                    style: AppStyles.black15BoldStyle.copyWith(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            HeightSpace(30),
          ],
        ),
      ),
    );
  }

  showLogutDialog(BuildContext parentContext) {
    showDialog(
      context: parentContext,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20).r,
          ),
          child: Container(
            color: Colors.white,
            child: SizedBox(
              height: 300.h,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.warning_amber_outlined,
                      color: Colors.redAccent,
                      size: 50.sp,
                    ),
                    HeightSpace(10),
                    Text('Logout?', style: AppStyles.black18BoldStyle),
                    HeightSpace(20),
                    Text(
                      'Are you sure you want to logout?',
                      style: AppStyles.grey12MediumStyle,
                    ),
                    HeightSpace(10),
                    PrimayButtonWidget(
                      buttonColor: Colors.redAccent,
                      buttonText: 'Yes, Logout',
                      onPress: () {
                        parentContext.read<AuthCubit>().logout();
                        parentContext.pushReplacementNamed(
                          AppRoutes.loginScreen,
                        );
                      },
                    ),
                    const HeightSpace(12),
                    PrimayButtonWidget(
                      textColor: Colors.black,
                      buttonColor: Colors.white,
                      buttonText: 'No, Cancel',

                      onPress: () {
                        context.pop();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
