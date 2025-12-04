import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/student_repository.dart';

class FetchStudentDataUsecase {
  final StudentRepository _studentRepository;
  FetchStudentDataUsecase(this._studentRepository);

  Future execute(SearchParamsEntity searchParams) {
    return _studentRepository.fetchStudentData(searchParams);
  }
}
