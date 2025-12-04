import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_repository.dart';

class UpdateSubjectUsecase {
  final SubjectRepository _subjectRepository;
  UpdateSubjectUsecase(this._subjectRepository);
  Future<BaseEntity> execute(
    int idSubject,
    String nameSubject,
    int credit,
    int idMajor,
  ) {
    return _subjectRepository.updateSubject(
      idSubject,
      nameSubject,
      credit,
      idMajor,
    );
  }
}
