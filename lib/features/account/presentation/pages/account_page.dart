import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/account/presentation/widgets/account_item_widget.dart';
import 'package:ecommerce_app/features/account/presentation/widgets/logout_sheet.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_state.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<UserBloc>()..add(const UsersListFetched()),
      child: const _AccountView(),
    );
  }
}

class _AccountView extends StatelessWidget {
  const _AccountView();

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<UserBloc, UserState>(
          buildWhen: (prev, curr) =>
              prev.users != curr.users || prev.isLoading != curr.isLoading,
          builder: (context, state) {
            if (state.isLoading) return const AppLoading();

            final user = state.users.isNotEmpty
                ? state.users[0] as Map<String, dynamic>
                : null;
            final username = user?['username'] ?? 'User';
            final email = user?['email'] ?? 'No email';

            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(context, username as String, email as String),
                  _buildStats(context),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _section(context, 'My Account'),
                        _item(context, Icons.receipt_long_outlined, 'My Orders', 'Track, return, or buy again'),
                        _item(context, Icons.person_2_outlined, 'My Details', 'Name, email, phone'),
                        _item(context, Icons.location_on_outlined, 'Address Book', 'Manage shipping addresses', route: AppRoutes.address),
                        _item(context, Icons.people_outlined, 'All Users', 'View all registered users', route: AppRoutes.usersList),
                        SizedBox(height: 24.h),
                        _section(context, 'Support'),
                        _item(context, Icons.help_outline, 'FAQs', 'Frequently asked questions'),
                        _item(context, Icons.headset_mic_outlined, 'Help Center', 'Contact our support team', badge: '2'),
                        SizedBox(height: 32.h),
                        Material(
                          color: cs.surface,
                          borderRadius: BorderRadius.circular(14.r),
                          child: InkWell(
                            onTap: () => showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              builder: (_) => LogoutSheet(parentContext: context),
                            ),
                            borderRadius: BorderRadius.circular(14.r),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                              child: Row(
                                children: [
                                  _iconBox(context, Icons.logout_outlined, cs.error),
                                  SizedBox(width: 14.w),
                                  Text('Sign Out', style: context.theme.textTheme.titleMedium?.copyWith(color: cs.error, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String name, String email) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 32.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [cs.primary, cs.primary.withValues(alpha: 0.8)]),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(28.r), bottomRight: Radius.circular(28.r)),
        boxShadow: [BoxShadow(color: cs.primary.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 30.r, backgroundColor: cs.onPrimary.withValues(alpha: 0.2), child: Icon(Icons.person, color: cs.onPrimary, size: 32.r)),
          SizedBox(width: 16.w),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: tt.titleLarge?.copyWith(color: cs.onPrimary)),
            SizedBox(height: 4.h),
            Text(email, style: tt.bodySmall?.copyWith(color: cs.onPrimary.withValues(alpha: 0.8))),
          ])),
          Icon(Icons.edit_outlined, color: cs.onPrimary, size: 22.r),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    final cs = context.theme.colorScheme;
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
      transform: Matrix4.translationValues(0, -20.h, 0),
      child: Material(
        elevation: 4, shadowColor: cs.primary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(18.r)),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _stat(context, '12', 'Orders'), _vDivider(context),
            _stat(context, '5', 'Wishlist'), _vDivider(context),
            _stat(context, '8', 'Reviews'),
          ]),
        ),
      ),
    );
  }

  Widget _stat(BuildContext context, String v, String l) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;
    return Column(children: [
      Text(v, style: tt.headlineMedium?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
      SizedBox(height: 4.h),
      Text(l, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
    ]);
  }

  Widget _vDivider(BuildContext context) => Container(width: 1, height: 36.h, color: context.theme.colorScheme.outline.withValues(alpha: 0.2));

  Widget _section(BuildContext context, String label) => Padding(
    padding: EdgeInsets.only(bottom: 12.h),
    child: Text(label, style: context.theme.textTheme.titleSmall?.copyWith(
      color: context.theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600, letterSpacing: 0.5,
    )),
  );

  Widget _iconBox(BuildContext context, IconData icon, Color color) => Container(
    padding: EdgeInsets.all(10.r),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12.r)),
    child: Icon(icon, color: color, size: 22.r),
  );

  Widget _item(BuildContext context, IconData icon, String title, String subtitle, {String? route, String? badge}) => AccountItemWidget(
    title: title,
    subtitle: subtitle,
    icon: Icon(icon, color: context.theme.colorScheme.primary, size: 22.r),
    onTap: route != null ? () => context.push(route) : null,
    trailing: badge != null
        ? Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(color: context.theme.colorScheme.error.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20.r)),
            child: Text(badge, style: context.theme.textTheme.labelLarge?.copyWith(color: context.theme.colorScheme.error, fontSize: 12.sp)),
          )
        : null,
  );
}