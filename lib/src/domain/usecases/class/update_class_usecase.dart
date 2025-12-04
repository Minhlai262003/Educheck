import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/class_repository.dart';

class UpdateClassUsecase {
  final ClassRepository _classRepository;

  UpdateClassUsecase(this._classRepository);

  Future<BaseEntity> execute(int id, String name, int majorId, int batchId) {
    return _classRepository.updateClass(id, name, majorId, batchId);
  }
}