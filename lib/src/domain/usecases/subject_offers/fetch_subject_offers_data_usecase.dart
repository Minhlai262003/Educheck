import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class FetchSubjectOffersDataUseCase {
  final SubjectOffersRepository _subjectOffersRepository;
  FetchSubjectOffersDataUseCase(this._subjectOffersRepository);

  Future execute(SearchParamsEntity searchParamsEntity) {
    return _subjectOffersRepository.fetchSubjectOffersData(searchParamsEntity);
  }
}
