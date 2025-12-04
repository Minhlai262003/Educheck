import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/login_entity.dart';
import 'package:educheck_web/src/domain/repositories/login_repository.dart';

class LoginUseCase {
  final LoginRepository loginRepository;

  LoginUseCase(this.loginRepository);

  Future<BaseEntity<LoginEntity>> execute(String email, String password, int platform) async {
    final response = await loginRepository.login(email, password, platform);
    
    // Return the complete LoginEntity rather than just the token
    return response;
  }
}

