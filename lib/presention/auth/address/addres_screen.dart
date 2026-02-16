import 'package:ecommerce_app/core/styling/app_styles.dart';

import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:ecommerce_app/presention/auth/address/widget/addres_item_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddresScreen extends StatelessWidget {
  const AddresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,

        backgroundColor: Colors.white,
        title: Text(
          'Address',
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
            Text('Saved Address', style: AppStyles.black15BoldStyle),
            HeightSpace(15),
            Expanded(
              child: ListView(
                children: [
                  AddresItemWidget(
                    address: 'Home',
                    addressDetails: '925 S Chugach St #APT 10, ...',
                  ),
                  AddresItemWidget(
                    address: 'Office',
                    addressDetails: '2438 6th Ave, Ketchikan,  USA',
                  ),
                  AddresItemWidget(
                    address: 'Apartment',
                    addressDetails: '92551 Vista Dr #B301, Juneau, Alaska',
                  ),
                  AddresItemWidget(
                    address: 'Parent’s House',
                    addressDetails: '94821 Ridge Top Cir, Anchorage, USA',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
