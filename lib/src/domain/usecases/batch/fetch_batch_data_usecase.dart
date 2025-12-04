import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/batch_repository.dart';

class FetchBatchDataUsecase {
  final BatchRepository _batchRepository;
  FetchBatchDataUsecase(this._batchRepository);
  Future execute(SearchParamsEntity searchParams) {
    return _batchRepository.fetchData(searchParams);
  }
}
