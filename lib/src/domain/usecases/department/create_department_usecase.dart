import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/repositories/department_repository.dart';

class CreateDepartmentUsecase {
  final DepartmentRepository _departmentRepository;
  CreateDepartmentUsecase(this._departmentRepository);

  Future<BaseEntity<DepartmentEntity>> execute(String name) {
    return _departmentRepository.createDepartment(name);
  }
}
