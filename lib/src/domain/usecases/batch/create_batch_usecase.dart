import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/repositories/batch_repository.dart';

class CreateBatchUsecase {
  final BatchRepository _batchRepository;
  CreateBatchUsecase(this._batchRepository);

  Future<BaseEntity<BatchEntity>> execute(String name) {
    return _batchRepository.createBatch(name);
  }
}
