import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String uid;
  final String email;
  final String name;
  final double balance;
  final DateTime createdAt;

  const UserEntity({
    required this.uid,
    required this.email,
    required this.name,
    required this.createdAt,
    required this.balance,
  });

  UserEntity copyWith({
    String? uid,
    String? email,
    String? name,
    DateTime? createdAt,
    double? balance,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      balance: balance ?? this.balance,
    );
  }

  @override
  List<Object?> get props => [uid, email, name, createdAt, balance];
}
