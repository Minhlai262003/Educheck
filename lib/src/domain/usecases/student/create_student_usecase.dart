import 'package:educheck_web/src/domain/entities/student_entity.dart';
import 'package:educheck_web/src/domain/repositories/student_repository.dart';

class CreateStudentUsecase {
  final StudentRepository _studentRepository;
  CreateStudentUsecase(this._studentRepository);

  Future execute(StudentEntity student) {
    return _studentRepository.createStudent(student);
  }
}
