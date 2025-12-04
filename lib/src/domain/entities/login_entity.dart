import 'package:educheck_web/src/domain/entities/user_entity.dart';

class LoginEntity {
  final String accessToken;
  final String refreshToken;
  final UserEntity user;

  LoginEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });
}