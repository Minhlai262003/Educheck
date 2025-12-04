import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';

abstract class SemesterRepository {
  Future<BaseEntity<PaginatedEntity<SemesterEntity>>> fetchSemesterData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<SemesterEntity>> createSemester(
    String nameSemester,
    int idBatch,
    String startDate,
    String endDate,
  );
  Future<BaseEntity> deleteSemester(int id);
  Future<BaseEntity> updateSemester(
    int idSemester,
    String nameSemester,
    int idBatch,
    String startDate,
    String endDate,
  );
}
