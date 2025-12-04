import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class MarkAttendanceStudentUsecase {
  final TeacherRepository _teacherRepository;
  
  MarkAttendanceStudentUsecase(this._teacherRepository);
  
  Future<BaseEntity> execute(int scheduleId, int studentId) {
    return _teacherRepository.markAttendanceStudent(scheduleId, studentId);
  }
}