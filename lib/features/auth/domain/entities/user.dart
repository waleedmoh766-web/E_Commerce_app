import 'package:ecommerce_app/core/imports/packages_imports.dart';

class User extends Equatable {
  final String token;
  final int userId;
  final String username;

  const User({
    required this.token,
    this.userId = 0,
    this.username = '',
  });

  @override
  List<Object?> get props => [token, userId, username];
}
