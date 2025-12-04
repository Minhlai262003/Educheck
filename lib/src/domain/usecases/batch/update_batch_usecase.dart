import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/batch_repository.dart';

class UpdateBatchUsecase {
  final BatchRepository _batchRepository;
  UpdateBatchUsecase(this._batchRepository);
  Future<BaseEntity> execute(int id, String name) {
    return _batchRepository.updateBatch(id, name);
  }
}
