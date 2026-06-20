import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_state.dart';

class UserDetailPage extends StatelessWidget {
  final int userId;

  const UserDetailPage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<UserBloc>()..add(UserByIdFetched(userId: userId)),
      child: _UserDetailView(userId: userId),
    );
  }
}

class _UserDetailView extends StatelessWidget {
  final int userId;

  const _UserDetailView({required this.userId});

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;
    final cs = context.theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_outline, color: cs.error),
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
      body: BlocListener<UserBloc, UserState>(
        listenWhen: (prev, curr) =>
            prev.isSuccess != curr.isSuccess || prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.successMessage != null) {
            context.showSnackBar(state.successMessage!);
          }
          if (state.isSuccess && state.user == null) {
            context.pop(true);
          }
          if (state.errorMessage != null) {
            context.showErrorSnackBar(state.errorMessage!);
          }
        },
        child: BlocBuilder<UserBloc, UserState>(
          buildWhen: (prev, curr) =>
              prev.isLoading != curr.isLoading ||
              prev.user != curr.user ||
              prev.errorMessage != curr.errorMessage,
          builder: (context, state) {
            if (state.isLoading) return const AppLoading();
            if (state.errorMessage != null) {
              return AppError(
                message: state.errorMessage!,
                onRetry: () => context.read<UserBloc>().add(UserByIdFetched(userId: userId)),
              );
            }
            final user = state.user;
            if (user == null) {
              return const AppEmptyState(title: 'User not found', subtitle: 'Could not load user');
            }

            return SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 40.r,
                      backgroundColor: cs.primary.withValues(alpha: 0.1),
                      child: Icon(Icons.person, size: 40.r, color: cs.primary),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: Text(user['username'] ?? '', style: tt.headlineSmall),
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: Text(user['email'] ?? '', style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                  ),
                  SizedBox(height: 24.h),
                  _section(context, 'User Information'),
                  _infoRow(context, 'Username', user['username'] ?? ''),
                  _infoRow(context, 'Email', user['email'] ?? ''),
                  _infoRow(context, 'Password', '••••••••'),
                  SizedBox(height: 32.h),
                  Center(
                    child: AppButton(
                      label: 'Edit User',
                      icon: Icons.edit,
                      onPressed: () => context.push(AppRoutes.editUser, extra: user),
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

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete User'),
        content: const Text('Are you sure you want to delete this user?'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              context.pop();
              context.read<UserBloc>().add(UserDeleted(userId: userId));
            },
            child: Text('Delete', style: TextStyle(color: context.theme.colorScheme.error)),
          ),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        label,
        style: context.theme.textTheme.titleSmall?.copyWith(
          color: context.theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, String label, String value) {
    final tt = context.theme.textTheme;
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          SizedBox(width: 120.w, child: Text(label, style: tt.bodySmall?.copyWith(color: context.theme.colorScheme.onSurfaceVariant))),
          Expanded(child: Text(value, style: tt.bodyMedium)),
        ],
      ),
    );
  }
}