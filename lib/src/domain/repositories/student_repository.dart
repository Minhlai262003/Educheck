import 'dart:typed_data';

import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/student_entity.dart';

abstract class StudentRepository {
  Future<BaseEntity<PaginatedEntity<StudentEntity>>> fetchStudentData(
    SearchParamsEntity searchParams,
  );
  Future<BaseEntity<StudentEntity>> createStudent(StudentEntity student);
  Future<BaseEntity> updateStudent(StudentEntity student);
  Future<BaseEntity> deleteStudent(int id);
  Future<BaseEntity> importFileListStudents(
    Uint8List bytes,
    String fileName,
    String mimeType,
  );
}
