import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/repositories/class_repository.dart';

class CreateClassUsecase {
  final ClassRepository _classRepository;

  CreateClassUsecase(this._classRepository);

  Future<BaseEntity<ClassEntity>> execute(String name, int majorId, int batchId) {
    return _classRepository.createClass(name, majorId, batchId);
  }
}