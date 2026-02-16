import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/styling/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';

class AccountItemWidget extends StatelessWidget {
  final String? title;
  final Widget? iconPath; // This is a Widget, not IconData
  final VoidCallback? onTap;

  const AccountItemWidget({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Row(
        children: [
          if (iconPath != null) ...[iconPath!, const WidthSpace(16)],
          Text(
            title ?? '',
            style: AppStyles.black15BoldStyle.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
        ],
      ),
    );
  }
}
