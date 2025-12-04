import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/major_repository.dart';

class UpdateMajorUsecase {
  final MajorRepository _majorRepository;
  UpdateMajorUsecase(this._majorRepository);

  Future<BaseEntity> execute(int idMajor, String nameMajor, int idDepartment) {
    return _majorRepository.updateMajor(idMajor, nameMajor, idDepartment);
  }
}
