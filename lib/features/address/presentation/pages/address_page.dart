import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/address/presentation/widgets/address_item_widget.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
                children: [
                  _buildSectionHeader(context),
                  SizedBox(height: 16.h),
                  AddressItemWidget(
                    address: 'Home',
                    addressDetails:
                        '925 S Chugach St #APT 10, Anchorage, Alaska 99501, United States',
                    isDefault: true,
                    onEdit: () {},
                    onDelete: () {},
                  ),
                  AddressItemWidget(
                    address: 'Office',
                    addressDetails:
                        '2438 6th Ave, Ketchikan, Alaska 99901, United States',
                    onEdit: () {},
                    onDelete: () {},
                  ),
                  AddressItemWidget(
                    address: 'Apartment',
                    addressDetails:
                        '92551 Vista Dr #B301, Juneau, Alaska 99801, United States',
                    onEdit: () {},
                    onDelete: () {},
                  ),
                  AddressItemWidget(
                    address: "Parent's House",
                    addressDetails:
                        '94821 Ridge Top Cir, Anchorage, Alaska 99516, United States',
                    onEdit: () {},
                    onDelete: () {},
                  ),
                  SizedBox(height: 24.h),
                  _buildAddButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 28.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cs.primary, cs.primary.withValues(alpha: 0.85)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28.r),
          bottomRight: Radius.circular(28.r),
        ),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: cs.onPrimary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    color: cs.onPrimary,
                    size: 22.r,
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: cs.onPrimary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(
                  Icons.location_on_rounded,
                  color: cs.onPrimary,
                  size: 26.r,
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shipping Address',
                      style: tt.titleLarge?.copyWith(color: cs.onPrimary),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'Manage your delivery addresses',
                      style: tt.bodySmall?.copyWith(
                        color: cs.onPrimary.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Saved Addresses',
          style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          '${4} addresses',
          style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildAddButton(BuildContext context) {
    final cs = context.theme.colorScheme;

    return OutlinedButton.icon(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        foregroundColor: cs.primary,
        side: BorderSide(color: cs.primary.withValues(alpha: 0.3), width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 16.h),
      ),
      icon: Icon(Icons.add_rounded, size: 22.r),
      label: Text(
        'Add New Address',
        style: context.theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: cs.primary,
        ),
      ),
    );
  }
}
