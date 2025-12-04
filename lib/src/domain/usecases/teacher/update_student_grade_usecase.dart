import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class UpdateStudentGradeUsecase {
  final TeacherRepository _teacherRepository;
  UpdateStudentGradeUsecase(this._teacherRepository);

  Future execute(int subjectOfferId, int studentId, double? attendance, double? checkpoint, double? finalExam) {
    return _teacherRepository.updateStudentGrade(
      subjectOfferId,
      studentId,
      attendance,
      checkpoint,
      finalExam,
    );
  }
}
