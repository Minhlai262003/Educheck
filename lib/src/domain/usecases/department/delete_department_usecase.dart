import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/department_repository.dart';

class DeleteDepartmentUsecase {
  final DepartmentRepository _departmentRepository;
  DeleteDepartmentUsecase(this._departmentRepository);

  Future<BaseEntity> execute(int id) {
    return _departmentRepository.deleteDepartment(id);
  }
}
