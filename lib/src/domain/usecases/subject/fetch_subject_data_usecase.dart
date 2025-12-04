import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_repository.dart';

class FetchSubjectDataUsecase {
  final SubjectRepository _subjectRepository;
  FetchSubjectDataUsecase(this._subjectRepository);

  Future execute(SearchParamsEntity searchParams) {
    return _subjectRepository.fetchSubjectData(searchParams);
  }
}
