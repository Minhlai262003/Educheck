import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/repositories/department_repository.dart';

class UpdateDepartmentUsecase {
  final DepartmentRepository _departmentRepository;
  UpdateDepartmentUsecase(this._departmentRepository);

  Future<BaseEntity<DepartmentEntity>> execute(int id, String name) {
    return _departmentRepository.updateDepartment(id, name);
  }
}
