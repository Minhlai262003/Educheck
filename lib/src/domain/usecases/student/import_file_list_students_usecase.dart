import 'dart:typed_data';

import 'package:educheck_web/src/domain/repositories/student_repository.dart';

class ImportFileListStudentsUsecase {
  final StudentRepository _studentRepository;
  ImportFileListStudentsUsecase(this._studentRepository);

  Future execute(Uint8List bytes, String fileName, String mimeType) {
    return _studentRepository.importFileListStudents(bytes, fileName, mimeType);
  }
}
