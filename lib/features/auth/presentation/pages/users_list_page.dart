import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/core/injection/injection.dart';
import 'package:ecommerce_app/core/routing/app_routes.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_bloc.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_event.dart';
import 'package:ecommerce_app/features/auth/presentation/bloc/user_management/user_state.dart';

class UsersListPage extends StatelessWidget {
  const UsersListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<UserBloc>()..add(const UsersListFetched()),
      child: const _UsersListView(),
    );
  }
}

class _UsersListView extends StatelessWidget {
  const _UsersListView();

  @override
  Widget build(BuildContext context) {
    final tt = context.theme.textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: BlocBuilder<UserBloc, UserState>(
        buildWhen: (prev, curr) =>
            prev.isLoading != curr.isLoading ||
            prev.users != curr.users ||
            prev.errorMessage != curr.errorMessage,
        builder: (context, state) {
          if (state.isLoading) return const AppLoading();
          if (state.errorMessage != null) {
            return AppError(
              message: state.errorMessage!,
              onRetry: () => context.read<UserBloc>().add(const UsersListFetched()),
            );
          }
          if (state.users.isEmpty) {
            return const AppEmptyState(title: 'No users', subtitle: 'No users found');
          }
          return RefreshIndicator(
            onRefresh: () async {
              context.read<UserBloc>().add(const UsersListFetched());
            },
            child: ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: state.users.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: context.theme.colorScheme.outline.withValues(alpha: 0.2)),
              itemBuilder: (context, index) {
                final user = state.users[index] as Map<String, dynamic>;
                final id = user['id'] ?? 0;
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: context.theme.colorScheme.primary.withValues(alpha: 0.1),
                    child: Icon(Icons.person, color: context.theme.colorScheme.primary),
                  ),
                  title: Text(user['username'] ?? 'User #$id', style: tt.titleSmall),
                  subtitle: Text(user['email'] ?? '', style: tt.bodySmall),
                  trailing: Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.userDetail, extra: id),
                );
              },
            ),
          );
        },
      ),
    );
  }
}