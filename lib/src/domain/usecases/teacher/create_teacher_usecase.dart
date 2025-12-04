import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class CreateTeacherUsecase {
  final TeacherRepository _teacherRepository;
  CreateTeacherUsecase(this._teacherRepository);

  Future execute(TeacherEntity teacher) {
    return _teacherRepository.createTeacher(teacher);
  }
}
