import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/repositories/semester_repository.dart';

class CreateSemesterUsecase {
  final SemesterRepository _semesterRepository;
  CreateSemesterUsecase(this._semesterRepository);

  Future<BaseEntity<SemesterEntity>> execute(String nameSemester, int idBatch, String startDate, String endDate) {
    return _semesterRepository.createSemester(nameSemester, idBatch, startDate, endDate);
  }
}
