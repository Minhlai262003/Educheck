import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/semester_repository.dart';

class UpdateSemesterUsecase {
  final SemesterRepository _semesterRepository;
  UpdateSemesterUsecase(this._semesterRepository);

  Future<BaseEntity> execute(int idSemester, String nameSemester, int idBatch, String startDate, String endDate) {
    return _semesterRepository.updateSemester(idSemester, nameSemester, idBatch, startDate, endDate);
  }
}
