import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/profile/profile_remote.dart';
import 'package:educheck_web/src/data/remotes/profile/requests/change_password_request.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/user_entity.dart';
import 'package:educheck_web/src/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemote _profileRemote;
  
  ProfileRepositoryImpl(this._profileRemote);
  
  @override
  Future<BaseEntity<UserEntity>> fetchProfile() async {
    try {
      final response = await _profileRemote.getProfile();
      
      return BaseEntity<UserEntity>(
        response.data?.toEntity(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
  
  @override
  Future<BaseEntity> changePassword(
    String oldPassword,
    String newPassword,
    String confirmPassword
  ) async {
    try {
      final response = await _profileRemote.changePassword(
        ChangePasswordRequest(
          currentPassword: oldPassword, 
          newPassword: newPassword, 
          newPasswordConfirmation: confirmPassword
        ),
      );
      
      return BaseEntity(
        null,
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}