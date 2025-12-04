import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/batch_repository.dart';

class DeleteBatchUsecase {
  final BatchRepository _batchRepository;
  DeleteBatchUsecase(this._batchRepository);

  Future<BaseEntity> execute(int id) {
    return _batchRepository.deleteBatch(id);
  }
}
