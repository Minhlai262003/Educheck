import 'package:educheck_web/src/domain/entities/login_entity.dart';
import 'package:educheck_web/src/data/models/user_model.dart';

class LoginModel {
  final String accessToken;
  final String refreshToken;
  final UserModel user;

  LoginModel({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );
  }

  LoginEntity toEntity() {
    return LoginEntity(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: user.toEntity(),
    );
  }
}