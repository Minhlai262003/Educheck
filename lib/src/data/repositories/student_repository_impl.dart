import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/student/requests/student_request.dart';
import 'package:educheck_web/src/data/remotes/student/student_api_helper.dart';
import 'package:educheck_web/src/data/remotes/student/student_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/student_entity.dart';
import 'package:educheck_web/src/domain/repositories/student_repository.dart';

class StudentRepositoryImpl implements StudentRepository {
  final StudentRemote _studentRemote;
  final StudentApiHelper _studentApiHelper;
  StudentRepositoryImpl(this._studentRemote, this._studentApiHelper);
  @override
  Future<BaseEntity<PaginatedEntity<StudentEntity>>> fetchStudentData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final fetchStudentDataResponse = await _studentRemote.fetchStudentData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['major_id'] as int?,
        searchParams.filters?['classes_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<StudentEntity>>(
        PaginatedEntity(
          data:
              fetchStudentDataResponse.data!.data
                  .map((data) => data.toEntity())
                  .toList(),
          currentPage: fetchStudentDataResponse.data!.currentPage,
          lastPage: fetchStudentDataResponse.data!.lastPage,
          perPage: fetchStudentDataResponse.data!.perPage,
          total: fetchStudentDataResponse.data!.total,
        ),
        fetchStudentDataResponse.success,
        fetchStudentDataResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<StudentEntity>> createStudent(StudentEntity student) async {
    try {
      final createStudentResponse = await _studentRemote.createSubject(
        StudentRequest(
          firstName: student.firstName,
          lastName: student.lastName,
          email: student.email,
          gender: student.gender,
          dateOfBirth: student.dateOfBirth,
          address: student.address,
          phoneNumber: student.phoneNumber,
          enrollmentDate: student.enrollmentDate,
          graduationDate: student.graduationDate,
          majorId: student.major!.id!,
          classId: student.classroom!.id!,
        ),
      );
      return BaseEntity<StudentEntity>(
        createStudentResponse.data?.toEntity(),
        createStudentResponse.success,
        createStudentResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> updateStudent(StudentEntity student) async {
    try {
      final updateStudentResponse = await _studentRemote.updateSubject(
        student.id!,
        StudentRequest(
          firstName: student.firstName,
          lastName: student.lastName,
          email: student.email,
          gender: student.gender,
          dateOfBirth: student.dateOfBirth,
          address: student.address,
          phoneNumber: student.phoneNumber,
          enrollmentDate: student.enrollmentDate,
          graduationDate: student.graduationDate,
          majorId: student.major!.id!,
          classId: student.classroom!.id!,
        ),
      );
      return BaseEntity(
        null,
        updateStudentResponse.success,
        updateStudentResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteStudent(int id) async {
    try {
      final deleteStudent = await _studentRemote.deleteStudent(id);
      return BaseEntity(null, deleteStudent.success, deleteStudent.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> importFileListStudents(
    Uint8List bytes,
    String fileName,
    String mimeType,
  ) async {
    try {
      final importFileResponse = await _studentApiHelper.importStudentsFile(
        fileBytes: bytes,
        fileName: fileName,
        mimeType: mimeType,
      );
      return BaseEntity(
        importFileResponse.data,
        importFileResponse.success,
        importFileResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}
