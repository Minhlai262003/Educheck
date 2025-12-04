import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/major_repository.dart';

class DeleteMajorUsecase {
  final MajorRepository _majorRepository;
  DeleteMajorUsecase(this._majorRepository);

  Future<BaseEntity> execute(int id) {
    return _majorRepository.deleteMajor(id);
  }
}
