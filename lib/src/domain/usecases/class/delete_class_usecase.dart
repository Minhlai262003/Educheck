import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/class_repository.dart';

class DeleteClassUsecase {
  final ClassRepository _classRepository;

  DeleteClassUsecase(this._classRepository);

  Future<BaseEntity> execute(int id) {
    return _classRepository.deleteClass(id);
  }
}