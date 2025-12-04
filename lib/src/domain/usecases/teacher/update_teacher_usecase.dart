import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class UpdateTeacherUsecase {
  final TeacherRepository _teacherRepository;
  UpdateTeacherUsecase(this._teacherRepository);

  Future execute(TeacherEntity teacher) {
    return _teacherRepository.updateTeacher(teacher);
  }
}
