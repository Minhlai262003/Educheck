import 'package:educheck_web/src/core/token_manager.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/login_repository.dart';

class LogoutUseCase {
  final LoginRepository loginRepository;
  final TokenManager tokenManager;

  LogoutUseCase(this.loginRepository, this.tokenManager);

  Future<BaseEntity<void>> execute() async {
    final response = await loginRepository.logout();

    if (response.success == true) {
      // Perform any additional cleanup if necessary
      tokenManager.clearAllTokens(); // Clear tokens from storage
      return BaseEntity<void>(null, true, 'Logout successful');
    } else {
      return BaseEntity<void>(null, false, response.message ?? 'Logout failed');
    }
  }
}