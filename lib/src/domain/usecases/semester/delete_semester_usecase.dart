import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/semester_repository.dart';

class DeleteSemesterUsecase {
  final SemesterRepository _semesterRepository;
  DeleteSemesterUsecase(this._semesterRepository);

  Future<BaseEntity> execute(int id) {
    return _semesterRepository.deleteSemester(id);
  }
}
