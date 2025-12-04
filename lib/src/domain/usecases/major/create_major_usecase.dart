import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/repositories/major_repository.dart';

class CreateMajorUsecase {
  final MajorRepository _majorRepository;
  CreateMajorUsecase(this._majorRepository);

  Future<BaseEntity<MajorEntity>> execute(String nameMajor, int idDepartment) {
    return _majorRepository.createMajor(nameMajor, idDepartment);
  }
}
