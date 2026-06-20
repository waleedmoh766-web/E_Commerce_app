import 'package:ecommerce_app/core/imports/packages_imports.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class UsersListFetched extends UserEvent {
  const UsersListFetched();
}

class UserByIdFetched extends UserEvent {
  final int userId;

  const UserByIdFetched({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class UserUpdated extends UserEvent {
  final int userId;
  final Map<String, dynamic> data;

  const UserUpdated({required this.userId, required this.data});

  @override
  List<Object?> get props => [userId, data];
}

class UserDeleted extends UserEvent {
  final int userId;

  const UserDeleted({required this.userId});

  @override
  List<Object?> get props => [userId];
}