import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/department/fetch_department_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/create_teacher_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/delete_teacher_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/fetch_teacher_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/update_teacher_usecase.dart';
import 'package:rxdart/rxdart.dart';

class TeacherManagementBloc {
  final CreateTeacherUsecase _createTeacherUsecase;
  final UpdateTeacherUsecase _updateTeacherUsecase;
  final DeleteTeacherUsecase _deleteTeacherUsecase;
  final FetchDepartmentDataUsecase _fetchDepartmentDataUsecase;
  final FetchTeacherDataUsecase _fetchTeacherDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  TeacherManagementBloc(
    this._createTeacherUsecase,
    this._updateTeacherUsecase,
    this._deleteTeacherUsecase,
    this._fetchDepartmentDataUsecase,
    this._fetchTeacherDataUsecase,
    this._keyWordSearch,
  );

  final _listDepartmentBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<DepartmentEntity>>>();
  Stream<BaseEntity<PaginatedEntity<DepartmentEntity>>>
  get listDepartmentStream => _listDepartmentBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteTeacherBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteTeacherStream =>
      _notificationDeleteTeacherBehaviorSubject.stream;
  final _listTeacherBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<TeacherEntity>>>();
  Stream<BaseEntity<PaginatedEntity<TeacherEntity>>> get listTeacherStream =>
      _listTeacherBehaviorSubject.stream;
  final _keyWordTeacherBehaviorSubject = BehaviorSubject<String?>();
  //key word search
  Stream<String?> get keyWordTeacherStream =>
      _keyWordTeacherBehaviorSubject.stream;
  final _filterDepartmentBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterDepartmentStream =>
      _filterDepartmentBehaviorSubject.stream;
  int? valueDepartment;
  String? keyWordTeacher;
  int? perPageTeacher;
  int? pageTeacher;
  Map<String, dynamic>? filterTeacher;
  void initTeacherPage() async {
    perPageTeacher = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageTeacher = keyWord.currentPage;
      keyWordTeacher = keyWord.keyValue;
      filterTeacher = keyWord.filterSearch;
      updateKeyWordTeacherStream(keyWordTeacher);
      updateFilterDepartmentStream(filterTeacher?['department_id'] as int?);
    } else {
      pageTeacher = 1;
    }
    await Future.wait([fetchTeacherData(), fetchAllDepartmentData()]);
  }

  Future<void> fetchAllDepartmentData() async {
    final data = await _fetchDepartmentDataUsecase.execute(
      SearchParamsEntity(),
    );
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listDepartmentBehaviorSubject.add(data);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteTeacherBehaviorSubject.add(null);
  }

  Future<void> fetchTeacherData() async {
    final data = await _fetchTeacherDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordTeacher,
        perPage: perPageTeacher,
        page: pageTeacher,
        filters: filterTeacher,
      ),
    );
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listTeacherBehaviorSubject.add(data);
    }
  }

  Future<void> fetchAllTeacherData() async {
    final data = await _fetchTeacherDataUsecase.execute(SearchParamsEntity());
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listTeacherBehaviorSubject.add(data);
    }
  }

  void updateKeywordTeacher(String keyword) async {
    keyWordTeacher = keyword;
    pageTeacher = 1;
    await fetchTeacherData();
  }

  void updatePageTeacher(int page) async {
    pageTeacher = page;
    await fetchTeacherData();
  }

  void updatePerPageTeacher(int perPage) async {
    perPageTeacher = perPage;
    await fetchTeacherData();
  }

  void updateFilterTeacher(int? deparmentID) async {
    filterTeacher = {"department_id": deparmentID};
    pageTeacher = 1;
    await fetchTeacherData();
  }

  void updateKeyWordTeacherStream(String? keyword) =>
      _keyWordTeacherBehaviorSubject.add(keyword);
  void updateFilterDepartmentStream(int? deparmentID) =>
      _filterDepartmentBehaviorSubject.add(deparmentID);
  Future<BaseEntity> createteacher(TeacherEntity teacher) async {
    final result = await _createTeacherUsecase.execute(
      TeacherEntity(
        id: null,
        firstName: teacher.firstName,
        lastName: teacher.lastName,
        fullName: teacher.fullName,
        email: teacher.email,
        gender: teacher.gender,
        dateOfBirth: teacher.dateOfBirth,
        address: teacher.address,
        phoneNumber: teacher.phoneNumber,
        department: DepartmentEntity(
          id: valueDepartment,
          name: null,
          createdAt: null,
          updatedAt: null,
        ),
        startWorkingDate: teacher.startWorkingDate,
        createdAt: null,
        updatedAt: null,
      ),
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Teacher created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void updateValueDepartment(int value) {
    valueDepartment = value;
  }

  Future<void> deleteTeacher(int id) async {
    final result = await _deleteTeacherUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteTeacherBehaviorSubject.add(
        "Teacher deleted successfully",
      );
    } else {
      _notificationDeleteTeacherBehaviorSubject.add(result.message);
    }
  }

  Future<BaseEntity> updateteacher(TeacherEntity teacher) async {
    final result = await _updateTeacherUsecase.execute(
      TeacherEntity(
        id: teacher.id,
        firstName: teacher.firstName,
        lastName: teacher.lastName,
        fullName: teacher.fullName,
        email: teacher.email,
        gender: teacher.gender,
        dateOfBirth: teacher.dateOfBirth,
        address: teacher.address,
        phoneNumber: teacher.phoneNumber,
        department: DepartmentEntity(
          id: valueDepartment,
          name: null,
          createdAt: null,
          updatedAt: null,
        ),
        startWorkingDate: teacher.startWorkingDate,
        createdAt: null,
        updatedAt: null,
      ),
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Teacher updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageTeacher,
        keyValue: keyWordTeacher,
        filterSearch: filterTeacher,
      ),
      'teacher_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('teacher_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteTeacherBehaviorSubject.close();
    _listDepartmentBehaviorSubject.close();
    _listTeacherBehaviorSubject.close();
    _keyWordTeacherBehaviorSubject.close();
    _filterDepartmentBehaviorSubject.close();
    await saveKeyWord();
  }
}
