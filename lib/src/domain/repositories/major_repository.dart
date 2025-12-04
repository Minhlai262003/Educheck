import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';

abstract class MajorRepository {
  Future<BaseEntity<PaginatedEntity<MajorEntity>>> fetchMajorData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<MajorEntity>> createMajor(
    String nameMajor,
    int idDepartment,
  );
  Future<BaseEntity> deleteMajor(int id);
  Future<BaseEntity> updateMajor(
    int idMajor,
    String nameMajor,
    int idDepartment,
  );
}
