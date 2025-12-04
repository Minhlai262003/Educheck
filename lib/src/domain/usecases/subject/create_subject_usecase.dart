import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_repository.dart';

class CreateSubjectUsecase {
  final SubjectRepository _subjectRepository;
  CreateSubjectUsecase(this._subjectRepository);
  Future<BaseEntity<SubjectEntity>> execute(
    String nameSubject,
    int credit,
    int idMajor,
  ) {
    return _subjectRepository.createSubject(nameSubject, credit, idMajor);
  }
}
