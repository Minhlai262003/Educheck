import 'package:educheck_web/src/domain/entities/user_entity.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';

abstract class ProfileRepository {
  Future<BaseEntity<UserEntity>> fetchProfile();
  Future<BaseEntity<void>> changePassword(String oldPassword, String newPassword, String confirmPassword);
}