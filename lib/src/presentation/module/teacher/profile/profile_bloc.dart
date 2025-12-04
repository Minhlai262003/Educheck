import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/user_entity.dart';
import 'package:educheck_web/src/domain/usecases/profile/change_password_usecase.dart';
import 'package:educheck_web/src/domain/usecases/profile/fetch_profile_usecase.dart';
import 'package:rxdart/rxdart.dart';

class ProfileBloc {
  final FetchProfileUsecase _fetchProfileUsecase;
  final ChangePasswordUsecase _changePasswordUsecase;

  ProfileBloc(this._fetchProfileUsecase, this._changePasswordUsecase);

  // Stream for user data
  final _userBehaviorSubject = BehaviorSubject<UserEntity?>();
  Stream<UserEntity?> get userStream => _userBehaviorSubject.stream;

  // Stream for notifications/errors
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;

  // Stream for loading state
  final _loadingBehaviorSubject = BehaviorSubject<bool>.seeded(false);
  Stream<bool> get loadingStream => _loadingBehaviorSubject.stream;

  // Clear notifications
  void clearNotification() {
    _notificationBehaviorSubject.add(null);
  }

  // Fetch user profile data
  Future<void> fetchProfile() async {
    _loadingBehaviorSubject.add(true);
    
    try {
      final result = await _fetchProfileUsecase.execute();
      
      if (result.success == true && result.data != null) {
        _userBehaviorSubject.add(result.data);
      } else {
        // If fetching fails, add null to user stream and show error message
        _userBehaviorSubject.add(null);
        _notificationBehaviorSubject.add(result.message);
      }
    } catch (e) {
      _notificationBehaviorSubject.add("Error fetching profile: $e");
    } finally {
      _loadingBehaviorSubject.add(false);
    }
  }

  // Change password
  Future<BaseEntity> changePassword(String oldPassword, String newPassword, String confirmPassword) async {
    _loadingBehaviorSubject.add(true);
    
    try {
      final result = await _changePasswordUsecase.execute(
        oldPassword,
        newPassword,
        confirmPassword,
      );
      
      if (result.success == false) {
        _notificationBehaviorSubject.add(result.message);
      }
      
      return result;
    } catch (e) {
      final errorMessage = "Error changing password: $e";
      _notificationBehaviorSubject.add(errorMessage);
      return BaseEntity(null, false, errorMessage);
    } finally {
      _loadingBehaviorSubject.add(false);
    }
  }

  void dispose() {
    _userBehaviorSubject.close();
    _notificationBehaviorSubject.close();
    _loadingBehaviorSubject.close();
  }
}