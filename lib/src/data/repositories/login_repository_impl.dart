import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/login/login_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/login_entity.dart';
import 'package:educheck_web/src/domain/repositories/login_repository.dart';
import 'package:educheck_web/src/core/token_manager.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemote _loginRemote;
  final TokenManager _tokenManager;

  LoginRepositoryImpl(this._loginRemote, this._tokenManager);

  @override
  Future<BaseEntity<LoginEntity>> login(
    String email,
    String password,
    int platform,
  ) async {
    try {
      final response = await _loginRemote.login({
        'email': email,
        'password': password,
      }, 0);

      if (response.success == true) {
        // Convert response data to LoginEntity
        final loginEntity = response.data?.toEntity();

        // Save tokens using TokenManager
        if (loginEntity != null) {
          await _tokenManager.saveToken(
            loginEntity.accessToken,
            'access_token',
          );
          await _tokenManager.saveToken(
            loginEntity.refreshToken,
            'refresh_token',
          );
        }

        return BaseEntity<LoginEntity>(
          loginEntity,
          response.success,
          response.message,
        );
      } else {
        return BaseEntity<LoginEntity>(
          null,
          response.success,
          response.message ?? 'Login failed',
        );
      }
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        return BaseEntity<LoginEntity>(
          null,
          data?['success'] ?? false,
          data?['message'] ?? 'Unknown error',
        );
      } else {
        return BaseEntity<LoginEntity>(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<LoginEntity>> refreshAccessToken() async {
    try {
      final refreshToken = await _tokenManager.getToken('refresh_token');
      if (refreshToken == null) {
        await _tokenManager.clearAllTokens();
        return BaseEntity(null, false, 'Refresh token not found');
      }

      final response = await _loginRemote.refreshToken({
        'refresh_token': refreshToken,
      });

      if (response.success == true) {
        final loginEntity = response.data?.toEntity();
        if (loginEntity != null) {
          await _tokenManager.updateTokens(
            loginEntity.accessToken,
            loginEntity.refreshToken,
          );
        }
        return BaseEntity(loginEntity, true, response.message);
      } else {
        await _tokenManager.clearAllTokens();
        return BaseEntity(null, false, 'Refresh failed');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await _tokenManager.clearAllTokens();
        return BaseEntity(null, false, 'Session expired');
      }
      return BaseEntity(null, false, 'Failed to refresh token');
    } catch (e) {
      return BaseEntity(null, false, 'Unexpected error');
    }
  }

  
  @override
  Future<BaseEntity<void>> logout() async {
    try {
      // Get the access token for the Authorization header (handled by interceptor)
      final response = await _loginRemote.logout();

      // Clear tokens regardless of response
      await _tokenManager.clearAllTokens();

      if (response.success == true) {
        return BaseEntity<void>(null, true, 'Successfully logged out');
      } else {
        return BaseEntity<void>(null, false, response.message ?? 'Logout failed');
      }
    } on DioException catch (e) {
      // Even if the request fails, clear tokens locally
      await _tokenManager.clearAllTokens();
      final data = e.response?.data;
      return BaseEntity<void>(
        null,
        false,
        data?['message'] ?? 'Failed to logout',
      );
    } catch (e) {
      // Handle any other errors
      await _tokenManager.clearAllTokens();
      return BaseEntity<void>(null, false, 'Unexpected error during logout');
    }
  }
}
