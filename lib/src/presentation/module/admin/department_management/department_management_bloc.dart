import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/department/create_department_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/delete_department_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/fetch_department_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/update_department_usecase.dart';
import 'package:rxdart/rxdart.dart';

class DepartmentManagementBloc {
  final CreateDepartmentUsecase _createDepartmentUsecase;
  final UpdateDepartmentUsecase _updateDepartmentUsecase;
  final DeleteDepartmentUsecase _deleteDepartmentUsecase;
  final FetchDepartmentDataUsecase _fetchDepartmentDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  DepartmentManagementBloc(
    this._createDepartmentUsecase,
    this._deleteDepartmentUsecase,
    this._updateDepartmentUsecase,
    this._fetchDepartmentDataUsecase,
    this._keyWordSearch,
  );
  final _listDepartmentBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<DepartmentEntity>>>();
  Stream<BaseEntity<PaginatedEntity<DepartmentEntity>>>
  get listDepartmentStream => _listDepartmentBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteDepartmentBehaviorSubject =
      BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteDepartmentStream =>
      _notificationDeleteDepartmentBehaviorSubject.stream;

  final _keyWordDepartmentBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordDepartmentStream =>
      _keyWordDepartmentBehaviorSubject.stream;

  Future<BaseEntity> createDepartment(String name) async {
    final result = await _createDepartmentUsecase.execute(name);
    if (result.success == true) {
      _notificationBehaviorSubject.add("Department created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  String? keyWordDepartment;
  int? perPageDepartment;
  int? pageDepartment;

  void initDepartmentPage() async {
    perPageDepartment = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageDepartment = keyWord.currentPage;
      keyWordDepartment = keyWord.keyValue;
      updateKeyWordDepartmentStream(keyWordDepartment);
    } else {
      pageDepartment = 1;
    }
    await fetchDepartmentData();
  }

  Future<void> fetchDepartmentData() async {
    final data = await _fetchDepartmentDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordDepartment,
        perPage: perPageDepartment,
        page: pageDepartment,
      ),
    );
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listDepartmentBehaviorSubject.add(data);
    }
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

  void updateKeywordDepartment(String? keyword) async {
    keyWordDepartment = keyword;
    pageDepartment = 1;
    await fetchDepartmentData();
  }

  void updatePageDepartment(int page) async {
    pageDepartment = page;
    await fetchDepartmentData();
  }

  void updatePerPageDepartment(int perPage) async {
    perPageDepartment = perPage;
    await fetchDepartmentData();
  }

  void updateKeyWordDepartmentStream(String? keyword) =>
      _keyWordDepartmentBehaviorSubject.add(keyword);
  Future<BaseEntity> updateDepartment(int id, String name) async {
    final result = await _updateDepartmentUsecase.execute(id, name);
    if (result.success == true) {
      _notificationBehaviorSubject.add("Department updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteDepartment(int id) async {
    final result = await _deleteDepartmentUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteDepartmentBehaviorSubject.add(
        "Department deleted successfully",
      );
    } else {
      _notificationDeleteDepartmentBehaviorSubject.add(result.message);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteDepartmentBehaviorSubject.add(null);
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(currentPage: pageDepartment, keyValue: keyWordDepartment),
      'department_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('department_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteDepartmentBehaviorSubject.close();
    _listDepartmentBehaviorSubject.close();
    _keyWordDepartmentBehaviorSubject.close();
    await saveKeyWord();
  }
}
