import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/teacher/requests/teacher_request.dart';
import 'package:educheck_web/src/data/remotes/teacher/requests/grade_request.dart'; // Add this import
import 'package:educheck_web/src/data/remotes/teacher/teacher_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';

class TeacherRepositoryImpl implements TeacherRepository {
  final TeacherRemote _teacherRemote;
  TeacherRepositoryImpl(this._teacherRemote);
  @override
  Future<BaseEntity<PaginatedEntity<TeacherEntity>>> fetchTeacherData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final dataResponse = await _teacherRemote.fetchTeacherData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['department_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<TeacherEntity>>(
        PaginatedEntity(
          data: dataResponse.data!.data.map((data) => data.toEntity()).toList(),
          currentPage: dataResponse.data!.currentPage,
          lastPage: dataResponse.data!.lastPage,
          perPage: dataResponse.data!.perPage,
          total: dataResponse.data!.total,
        ),
        dataResponse.success,
        dataResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<TeacherEntity>> createTeacher(TeacherEntity teacher) async {
    try {
      final createTeacher = await _teacherRemote.createTeacher(
        TeacherRequest(
          firstName: teacher.firstName,
          lastName: teacher.lastName,
          email: teacher.email,
          gender: teacher.gender,
          dateOfBirth: teacher.dateOfBirth,
          address: teacher.address,
          phoneNumber: teacher.phoneNumber,
          departmentId: teacher.department?.id,
          startWorkingDate: teacher.startWorkingDate,
        ),
      );
      return BaseEntity<TeacherEntity>(
        createTeacher.data?.toEntity(),
        createTeacher.success,
        createTeacher.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteTeacher(int id) async {
    try {
      final deleteTeacherResponse = await _teacherRemote.deleteTeacher(id);
      return BaseEntity(
        null,
        deleteTeacherResponse.success,
        deleteTeacherResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> updateTeacher(TeacherEntity teacherRequest) async {
    try {
      final updateTeacherResponse = await _teacherRemote.updateTeacher(
        teacherRequest.id!,
        TeacherRequest(
          firstName: teacherRequest.firstName,
          lastName: teacherRequest.lastName,
          email: teacherRequest.email,
          gender: teacherRequest.gender,
          dateOfBirth: teacherRequest.dateOfBirth,
          address: teacherRequest.address,
          phoneNumber: teacherRequest.phoneNumber,
          departmentId: teacherRequest.department?.id,
          startWorkingDate: teacherRequest.startWorkingDate,
        ),
      );
      return BaseEntity(
        null,
        updateTeacherResponse.success,
        updateTeacherResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> markAttendanceStudent(int scheduleId, int studentId) async {
    try {
      final markAttendanceResponse = await _teacherRemote.markAttendanceStudent(scheduleId, studentId);
      return BaseEntity(
        null,
        markAttendanceResponse.success,
        markAttendanceResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        return BaseEntity(
          null,
          data['success'] ?? false,
          data['message'] ?? 'Unknown error',
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> updateStudentGrade(
    int subjectOfferId,
    int studentId,
    double? attendance,     // ← Changed parameters
    double? checkpoint,     // ← Changed parameters  
    double? finalExam,      // ← Changed parameters
  ) async {
    try {
      // Create GradeRequest with the provided values
      final gradeRequest = GradeRequest(
        attendance: attendance,
        checkpoint: checkpoint,
        finalExam: finalExam,
      );

      // Call the correct remote method
      final updateGradeResponse = await _teacherRemote.updateStudentGrade(
        subjectOfferId,
        studentId,
        gradeRequest,
      );

      return BaseEntity(
        null,
        updateGradeResponse.success,
        updateGradeResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}
