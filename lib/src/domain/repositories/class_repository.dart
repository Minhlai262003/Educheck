import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';

abstract class ClassRepository {
  Future<BaseEntity<PaginatedEntity<ClassEntity>>> fetchClassData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<ClassEntity>> createClass(
    String name,
    int majorId,
    int batchId,
  );
  Future<BaseEntity> deleteClass(int id);
  Future<BaseEntity<ClassEntity>> updateClass(
    int id,
    String name,
    int majorId,
    int batchId,
  );
}
