import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/major_repository.dart';

class FetchMajorDataUsecase {
  final MajorRepository _majorRepository;
  FetchMajorDataUsecase(this._majorRepository);

  Future execute(SearchParamsEntity searchParams) {
    return _majorRepository.fetchMajorData(searchParams);
  }
}
