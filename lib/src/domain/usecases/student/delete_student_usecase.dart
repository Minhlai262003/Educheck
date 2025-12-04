import 'package:educheck_web/src/domain/repositories/student_repository.dart';

class DeleteStudentUsecase {
  final StudentRepository _studentRepository;
  DeleteStudentUsecase(this._studentRepository);

  Future execute(int id) {
    return _studentRepository.deleteStudent(id);
  }
}
