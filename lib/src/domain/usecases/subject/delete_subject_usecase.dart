import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_repository.dart';

class DeleteSubjectUsecase {
  final SubjectRepository _subjectRepository;
  DeleteSubjectUsecase(this._subjectRepository);
  Future<BaseEntity> execute(int id) {
    return _subjectRepository.deleteSubject(id);
  }
}
