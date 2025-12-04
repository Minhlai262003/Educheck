import 'dart:typed_data';

import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/student_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/class/fetch_class_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/fetch_major_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/create_student_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/delete_student_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/fetch_student_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/import_file_list_students_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/update_student_usecase.dart';
import 'package:rxdart/rxdart.dart';

class StudentManagementBloc {
  final CreateStudentUsecase _createStudentUsecase;
  final UpdateStudentUsecase _updateStudentUsecase;
  final DeleteStudentUsecase _deleteStudentUsecase;
  final ImportFileListStudentsUsecase _importFileListStudentsUsecase;
  final FetchMajorDataUsecase _fetchMajorDataUsecase;
  final FetchClassDataUsecase _fetchClassDataUsecase;
  final FetchStudentDataUsecase _fetchStudentDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  StudentManagementBloc(
    this._createStudentUsecase,
    this._updateStudentUsecase,
    this._deleteStudentUsecase,
    this._importFileListStudentsUsecase,
    this._fetchMajorDataUsecase,
    this._fetchStudentDataUsecase,
    this._fetchClassDataUsecase,
    this._keyWordSearch,
  );
  final _listStudentBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<StudentEntity>>>();
  Stream<BaseEntity<PaginatedEntity<StudentEntity>>> get listStudentStream =>
      _listStudentBehaviorSubject.stream;
  final _listMajorBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<MajorEntity>>>();
  Stream<BaseEntity<PaginatedEntity<MajorEntity>>> get listMajorStream =>
      _listMajorBehaviorSubject.stream;

  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteStudentBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteStudentStream =>
      _notificationDeleteStudentBehaviorSubject.stream;
  final _listClassSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<ClassEntity>>>();
  Stream<BaseEntity<PaginatedEntity<ClassEntity>>> get listClassStream =>
      _listClassSubject.stream;
  //Key word search
  final _keyWordStudentBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordStudentStream =>
      _keyWordStudentBehaviorSubject.stream;
  final _filterMajorBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterMajorStream => _filterMajorBehaviorSubject.stream;
  final _filterClassBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterClassStream => _filterClassBehaviorSubject.stream;
  int? valueMajor;
  int? valueBatch;
  int? valueClassroom;
  String? keyWordStudent;
  int? perPageStudent;
  int? pageStudent;
  Map<String, dynamic>? filterStudent;

  void initBloc() async {
    perPageStudent = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageStudent = keyWord.currentPage;
      keyWordStudent = keyWord.keyValue;
      filterStudent = keyWord.filterSearch;

      updateKeyWordStudentStream(keyWordStudent);
      updateFilterClassStream(filterStudent?['classes_id'] as int?);
      updateFilterMajorStream(filterStudent?['major_id'] as int?);
    } else {
      pageStudent = 1;
    }
    await Future.wait([
      fetchStudentData(),
      fetchAllMajorData(),
      fetchAllClassData(),
    ]);
  }

  Future<void> fetchStudentData() async {
    final data = await _fetchStudentDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordStudent,
        perPage: perPageStudent,
        page: pageStudent,
        filters: filterStudent,
      ),
    );
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listStudentBehaviorSubject.add(data);
    }
  }

  Future<void> fetchAllMajorData() async {
    final listMajors = await _fetchMajorDataUsecase.execute(
      SearchParamsEntity(),
    );
    if (listMajors.success == false) {
      _notificationBehaviorSubject.add(listMajors.message);
    } else {
      _listMajorBehaviorSubject.add(listMajors);
    }
  }

  Future<void> fetchAllClassData() async {
    final result = await _fetchClassDataUsecase.execute(SearchParamsEntity());
    if (result.success == true) {
      _listClassSubject.add(result);
    } else {
      _notificationBehaviorSubject.add(
        result.message ?? "Failed to fetch class data",
      );
    }
  }

  void updateKeywordStudent(String keyword) async {
    keyWordStudent = keyword;
    pageStudent = 1;
    await fetchStudentData();
  }

  void updatePageStudent(int page) async {
    pageStudent = page;
    await fetchStudentData();
  }

  void updatePerPageStudent(int perPage) async {
    perPageStudent = perPage;
    await fetchStudentData();
  }

  void updateFilterStudent(int? majorID, int? classID) async {
    filterStudent = {"major_id": majorID, "classes_id": classID};
    pageStudent = 1;
    await fetchStudentData();
  }

  void updateKeyWordStudentStream(String? keyword) =>
      _keyWordStudentBehaviorSubject.add(keyword);
  void updateFilterMajorStream(int? keyword) =>
      _filterMajorBehaviorSubject.add(keyword);
  void updateFilterClassStream(int? keyword) =>
      _filterClassBehaviorSubject.add(keyword);
  Future<BaseEntity> createStudent(StudentEntity student) async {
    final result = await _createStudentUsecase.execute(
      StudentEntity(
        id: null,
        firstName: student.firstName,
        lastName: student.lastName,
        fullName: student.fullName,
        email: student.email,
        gender: student.gender,
        dateOfBirth: student.dateOfBirth,
        address: student.address,
        phoneNumber: student.phoneNumber,
        enrollmentDate: student.enrollmentDate,
        graduationDate: student.graduationDate,
        status: student.status,
        major: MajorEntity(
          id: valueMajor,
          name: null,
          createdAt: null,
          updatedAt: null,
        ),
        classroom: ClassEntity(
          id: valueClassroom,
          name: null,
          major: null,
          batch: null,
          createdAt: null,
          updatedAt: null,
        ),
        createdAt: null,
        updatedAt: null,
      ),
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Student created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteStudentBehaviorSubject.add(null);
  }

  void updateValueMajor(int value) {
    valueMajor = value;
  }

  void updateValueBatch(int value) {
    valueBatch = value;
  }

  void updateValueClassroom(int value) {
    valueClassroom = value;
  }

  Future<BaseEntity> updateStudent(StudentEntity student) async {
    final result = await _updateStudentUsecase.execute(
      StudentEntity(
        id: student.id,
        firstName: student.firstName,
        lastName: student.lastName,
        fullName: '${student.lastName} ${student.firstName}',
        email: student.email,
        gender: student.gender,
        dateOfBirth: student.dateOfBirth,
        address: student.address,
        phoneNumber: student.phoneNumber,
        enrollmentDate: student.enrollmentDate,
        graduationDate: student.graduationDate,
        status: student.status,
        major: MajorEntity(
          id: valueMajor,
          name: null,
          createdAt: null,
          updatedAt: null,
        ),
        classroom: ClassEntity(
          id: valueClassroom,
          name: null,
          major: null,
          batch: null,
          createdAt: null,
          updatedAt: null,
        ),
        createdAt: null,
        updatedAt: null,
      ),
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Student updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteStudent(int id) async {
    final result = await _deleteStudentUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteStudentBehaviorSubject.add(
        "Student deleted successfully",
      );
    } else {
      _notificationDeleteStudentBehaviorSubject.add(result.message);
    }
  }

  Future<BaseEntity> importFileListStudents(
    Uint8List bytes,
    String fileName,
    String mimeType,
  ) async {
    final result = await _importFileListStudentsUsecase.execute(
      bytes,
      fileName,
      mimeType,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Imported successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageStudent,
        keyValue: keyWordStudent,
        filterSearch: filterStudent,
      ),
      'student_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('student_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteStudentBehaviorSubject.close();
    _listClassSubject.close();
    _listStudentBehaviorSubject.close();
    _listMajorBehaviorSubject.close();
    _keyWordStudentBehaviorSubject.close();
    _filterClassBehaviorSubject.close();
    _filterMajorBehaviorSubject.close();
    await saveKeyWord();
  }
}
