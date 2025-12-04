import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class DeleteTeacherUsecase {
  final TeacherRepository _teacherRepository;
  DeleteTeacherUsecase(this._teacherRepository);

  Future execute(int id) {
    return _teacherRepository.deleteTeacher(id);
  }
}
