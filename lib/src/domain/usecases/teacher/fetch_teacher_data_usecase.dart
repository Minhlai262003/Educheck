import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class FetchTeacherDataUsecase {
  final TeacherRepository _teacherRepository;
  FetchTeacherDataUsecase(this._teacherRepository);

  Future execute(SearchParamsEntity searchParams) {
    return _teacherRepository.fetchTeacherData(searchParams);
  }
}
