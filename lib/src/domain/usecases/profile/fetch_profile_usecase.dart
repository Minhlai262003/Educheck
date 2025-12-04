import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/user_entity.dart';
import 'package:educheck_web/src/domain/repositories/profile_repository.dart';

class FetchProfileUsecase {
  final ProfileRepository _profileRepository;

  FetchProfileUsecase(this._profileRepository);

  Future<BaseEntity<UserEntity>> execute() {
    return _profileRepository.fetchProfile();
  }
}
