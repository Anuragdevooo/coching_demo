import '../../domain/entities/user.dart';

class LoginResponseModel {
  const LoginResponseModel({
    required this.id,
    required this.email,
    required this.name,
    required this.token,
  });

  final String id;
  final String email;
  final String name;
  final String token;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final user = (json['user'] as Map?)?.cast<String, dynamic>() ?? json;
    return LoginResponseModel(
      id: (user['id'] ?? '').toString(),
      email: (user['email'] ?? '').toString(),
      name: (user['name'] ?? '').toString(),
      token: (json['token'] ?? user['token'] ?? '').toString(),
    );
  }

  User toEntity() => User(id: id, email: email, name: name, token: token);
}
