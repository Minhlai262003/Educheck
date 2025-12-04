import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/semester_repository.dart';

class FetchSemesterDataUsecase {
  final SemesterRepository _semesterRepository;
  FetchSemesterDataUsecase(this._semesterRepository);

  Future execute(SearchParamsEntity searchParamsEntity) {
    return _semesterRepository.fetchSemesterData(searchParamsEntity);
  }
}
