import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/login_entity.dart';

abstract class LoginRepository {
  Future<BaseEntity<LoginEntity>> login(String email, String password, int platform);
  Future<BaseEntity<LoginEntity>> refreshAccessToken();
  Future<BaseEntity<void>> logout();
}