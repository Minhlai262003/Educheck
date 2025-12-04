import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';

abstract class TeacherRepository {
  Future<BaseEntity<PaginatedEntity<TeacherEntity>>> fetchTeacherData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<TeacherEntity>> createTeacher(TeacherEntity teacher);

  Future<BaseEntity> updateTeacher(TeacherEntity teacherRequest);

  Future<BaseEntity> deleteTeacher(int id);

  Future<BaseEntity> markAttendanceStudent(int scheduleId, int studentId);

  Future<BaseEntity> updateStudentGrade(
    int subjectOfferId,
    int studentId,
    double? attendance,
    double? checkpoint,
    double? finalExam,
  );
}
