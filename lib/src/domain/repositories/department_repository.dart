import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';

abstract class DepartmentRepository {
  Future<BaseEntity<PaginatedEntity<DepartmentEntity>>> fetchDepartmentData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<DepartmentEntity>> createDepartment(String name);
  Future<BaseEntity> deleteDepartment(int id);
  Future<BaseEntity<DepartmentEntity>> updateDepartment(int id, String name);
}
