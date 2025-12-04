import 'package:educheck_web/src/domain/entities/student_entity.dart';
import 'package:educheck_web/src/domain/repositories/student_repository.dart';

class UpdateStudentUsecase {
  final StudentRepository _studentRepository;
  UpdateStudentUsecase(this._studentRepository);

  Future execute(StudentEntity student) {
    return _studentRepository.updateStudent(student);
  }
}
