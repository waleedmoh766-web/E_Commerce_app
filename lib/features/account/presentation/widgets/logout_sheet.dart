import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/auth_event.dart';

class LogoutSheet extends StatelessWidget {
  final BuildContext parentContext;

  const LogoutSheet({super.key, required this.parentContext});

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;
    final tt = context.theme.textTheme;

    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 32.h),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w, height: 4.h,
            decoration: BoxDecoration(
              color: cs.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(color: cs.error.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(Icons.logout_outlined, color: cs.error, size: 36.r),
          ),
          SizedBox(height: 20.h),
          Text('Sign Out', style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 8.h),
          Text('Are you sure you want to sign out?', style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          SizedBox(height: 28.h),
          Row(
            children: [
              Expanded(child: AppButton(label: 'Cancel', variant: ButtonVariant.outline, onPressed: () => context.pop())),
              SizedBox(width: 12.w),
              Expanded(child: AppButton(
                label: 'Sign Out',
                onPressed: () {
                  parentContext.read<AuthBloc>().add(const LogoutRequested());
                  parentContext.go(AppRoutes.login);
                },
              )),
            ],
          ),
        ],
      ),
    );
  }
}
