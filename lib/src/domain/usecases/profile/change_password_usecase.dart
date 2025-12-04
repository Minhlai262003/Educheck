import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/profile_repository.dart';

class ChangePasswordUsecase {
  final ProfileRepository _profileRepository;

  ChangePasswordUsecase(this._profileRepository);

  Future<BaseEntity<void>> execute(String oldPassword, String newPassword, String confirmPassword) {
    return _profileRepository.changePassword(oldPassword, newPassword, confirmPassword);
  }
}
