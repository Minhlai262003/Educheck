import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';

abstract class SubjectRepository {
  Future<BaseEntity<PaginatedEntity<SubjectEntity>>> fetchSubjectData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<SubjectEntity>> createSubject(
    String nameSubject,
    int credit,
    int idMajor,
  );
  Future<BaseEntity> updateSubject(
    int idSubject,
    String nameSubject,
    int credit,
    int idMajor,
  );
  Future<BaseEntity> deleteSubject(int id);
}
