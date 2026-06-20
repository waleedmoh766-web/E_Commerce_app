import 'package:ecommerce_app/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.token,
    super.userId,
    super.username,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'] ?? '',
      userId: json['userId'] ?? 0,
      username: json['username'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'userId': userId,
        'username': username,
      };
}
