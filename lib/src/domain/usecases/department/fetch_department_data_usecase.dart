import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/department_repository.dart';

class FetchDepartmentDataUsecase {
  final DepartmentRepository _departmentRepository;
  FetchDepartmentDataUsecase(this._departmentRepository);

  Future execute(SearchParamsEntity searchParams) {
    return _departmentRepository.fetchDepartmentData(searchParams);
  }
}
