import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/department/fetch_department_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/create_major_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/delete_major_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/fetch_major_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/update_major_usecase.dart';
import 'package:rxdart/rxdart.dart';

class MajorManagementBloc {
  final CreateMajorUsecase _createMajorUsecase;
  final DeleteMajorUsecase _deleteMajorUsecase;
  final UpdateMajorUsecase _updateMajorUsecase;
  final FetchMajorDataUsecase _fetchMajorDataUsecase;
  final FetchDepartmentDataUsecase _fetchDepartmentDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  MajorManagementBloc(
    this._createMajorUsecase,
    this._deleteMajorUsecase,
    this._updateMajorUsecase,
    this._fetchMajorDataUsecase,
    this._fetchDepartmentDataUsecase,
    this._keyWordSearch,
  );

  final _listMajorBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<MajorEntity>>>();
  Stream<BaseEntity<PaginatedEntity<MajorEntity>>> get listMajorStream =>
      _listMajorBehaviorSubject.stream;

  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteMajorBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteMajorStream =>
      _notificationDeleteMajorBehaviorSubject.stream;
  final _listDepartmentBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<DepartmentEntity>>>();
  Stream<BaseEntity<PaginatedEntity<DepartmentEntity>>>
  get listDepartmentStream => _listDepartmentBehaviorSubject.stream;
  //key word search
  final _keyWordMajorBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordMajorStream => _keyWordMajorBehaviorSubject.stream;
  final _filterDepartmentBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterDepartmentStream =>
      _filterDepartmentBehaviorSubject.stream;
  int? _valueDepartment;
  String? keyWordMajor;
  int? perPageMajor;
  int? pageMajor;
  Map<String, dynamic>? filterMajor;
  void initBloc() async {
    perPageMajor = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageMajor = keyWord.currentPage;
      keyWordMajor = keyWord.keyValue;
      filterMajor = keyWord.filterSearch;
      updateKeyWordMajorStream(keyWordMajor);
      updateFilterDepartmentStream(filterMajor?['department_id'] as int?);
    } else {
      pageMajor = 1;
    }
    await Future.wait([fetchMajorData(), fetchAllDepartmentData()]);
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

  Future<void> fetchMajorData() async {
    final listMajors = await _fetchMajorDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordMajor,
        perPage: perPageMajor,
        page: pageMajor,
        filters: filterMajor,
      ),
    );
    if (listMajors.success == false) {
      _notificationBehaviorSubject.add(listMajors.message);
    } else {
      _listMajorBehaviorSubject.add(listMajors);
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

  void updateKeywordMajor(String keyword) async {
    keyWordMajor = keyword;
    pageMajor = 1;
    await fetchMajorData();
  }

  void updatePageMajor(int page) async {
    pageMajor = page;
    await fetchMajorData();
  }

  void updatePerPageMajor(int perPage) async {
    perPageMajor = perPage;
    await fetchMajorData();
  }

  void updateFilterMajor(int? deparmentID) async {
    filterMajor = {"department_id": deparmentID};
    pageMajor = 1;
    await fetchMajorData();
  }

  void updateKeyWordMajorStream(String? keyword) =>
      _keyWordMajorBehaviorSubject.add(keyword);
  void updateFilterDepartmentStream(int? deparmentID) =>
      _filterDepartmentBehaviorSubject.add(deparmentID);

  Future<BaseEntity> createMajor(String nameMajor) async {
    final result = await _createMajorUsecase.execute(
      nameMajor,
      _valueDepartment!,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Major created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteMajor(int id) async {
    final result = await _deleteMajorUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteMajorBehaviorSubject.add("Major deleted successfully");
    } else {
      _notificationDeleteMajorBehaviorSubject.add(result.message);
    }
  }

  Future<BaseEntity> updateMajor(int idMajor, String name) async {
    final result = await _updateMajorUsecase.execute(
      idMajor,
      name,
      _valueDepartment!,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Major updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void updateValueDepartment(int value) {
    _valueDepartment = value;
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteMajorBehaviorSubject.add(null);
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageMajor,
        keyValue: keyWordMajor,
        filterSearch: filterMajor,
      ),
      'major_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('major_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteMajorBehaviorSubject.close();
    _listDepartmentBehaviorSubject.close();
    _listMajorBehaviorSubject.close();
    _keyWordMajorBehaviorSubject.close();
    _filterDepartmentBehaviorSubject.close();
    await saveKeyWord();
  }
}
