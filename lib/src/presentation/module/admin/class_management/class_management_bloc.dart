import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/batch/fetch_batch_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/create_class_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/delete_class_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/fetch_class_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/update_class_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/fetch_major_data_usecase.dart';
import 'package:rxdart/rxdart.dart';

class ClassManagementBloc {
  final CreateClassUsecase _createClassUsecase;
  final DeleteClassUsecase _deleteClassUsecase;
  final UpdateClassUsecase _updateClassUsecase;
  final FetchBatchDataUsecase _fetchBatchDataUsecase;
  final FetchMajorDataUsecase _fetchMajorDataUsecase;
  final FetchClassDataUsecase _fetchClassDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  ClassManagementBloc(
    this._createClassUsecase,
    this._deleteClassUsecase,
    this._updateClassUsecase,
    this._fetchBatchDataUsecase,
    this._fetchMajorDataUsecase,
    this._fetchClassDataUsecase,
    this._keyWordSearch,
  );
  final _listBatchesBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<BatchEntity>>>();
  Stream<BaseEntity<PaginatedEntity<BatchEntity>>> get listBatchesStream =>
      _listBatchesBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteClassBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteClassStream =>
      _notificationDeleteClassBehaviorSubject.stream;
  final _listClassSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<ClassEntity>>>();
  Stream<BaseEntity<PaginatedEntity<ClassEntity>>> get listClassStream =>
      _listClassSubject.stream;
  final _listMajorBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<MajorEntity>>>();
  Stream<BaseEntity<PaginatedEntity<MajorEntity>>> get listMajorStream =>
      _listMajorBehaviorSubject.stream;
  //Key word search
  final _keyWordClassBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordClassStream => _keyWordClassBehaviorSubject.stream;
  final _filterBatchBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterBatchStream => _filterBatchBehaviorSubject.stream;
  final _filterMajorBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterMajorStream => _filterMajorBehaviorSubject.stream;
  int? _valueMajor;
  int? _valueBatch;
  int? pageClass;
  int? perPageClass;
  String? keyWordClass;
  Map<String, dynamic>? filterClass;
  void initBloc() async {
    perPageClass = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageClass = keyWord.currentPage;
      keyWordClass = keyWord.keyValue;
      filterClass = keyWord.filterSearch;
      updateKeyWordClassStream(keyWordClass);
      updateFilterBatchStream(filterClass?['batch_id'] as int?);
      updateFilterMajorStream(filterClass?['major_id'] as int?);
    } else {
      pageClass = 1;
    }
    await Future.wait([
      fetchClassData(),
      fetchAllMajorData(),
      fetchAllDataBatches(),
    ]);
  }

  Future<void> fetchAllDataBatches() async {
    final batches = await _fetchBatchDataUsecase.execute(SearchParamsEntity());
    if (batches.success == false) {
      _notificationBehaviorSubject.add(batches.message);
    } else {
      _listBatchesBehaviorSubject.add(batches);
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

  Future<void> fetchClassData() async {
    final result = await _fetchClassDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordClass,
        perPage: perPageClass,
        page: pageClass,
        filters: filterClass,
      ),
    );
    if (result.success == true) {
      _listClassSubject.add(result);
    } else {
      _notificationBehaviorSubject.add(
        result.message ?? "Failed to fetch class data",
      );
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

  void updateKeywordClass(String keyword) async {
    keyWordClass = keyword;
    pageClass = 1;
    await fetchClassData();
  }

  void updatePageClass(int page) async {
    pageClass = page;
    await fetchClassData();
  }

  void updatePerPageClass(int perPage) async {
    perPageClass = perPage;
    await fetchClassData();
  }

  void updateFilterClass(int? majorID, int? batchID) async {
    filterClass = {"major_id": majorID, "batch_id": batchID};
    pageClass = 1;
    await fetchClassData();
  }

  void updateKeyWordClassStream(String? keyword) =>
      _keyWordClassBehaviorSubject.add(keyword);
  void updateFilterBatchStream(int? keyword) =>
      _filterBatchBehaviorSubject.add(keyword);
  void updateFilterMajorStream(int? keyword) =>
      _filterMajorBehaviorSubject.add(keyword);
  Future<BaseEntity> createClass(String name) async {
    final result = await _createClassUsecase.execute(
      name,
      _valueMajor!,
      _valueBatch!,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Class created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteClass(int id) async {
    final result = await _deleteClassUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteClassBehaviorSubject.add("Class deleted successfully");
    } else {
      _notificationDeleteClassBehaviorSubject.add(result.message);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteClassBehaviorSubject.add(null);
  }

  Future<BaseEntity> updateClass(int id, String name) async {
    final result = await _updateClassUsecase.execute(
      id,
      name,
      _valueMajor!, // Use the selected major ID
      _valueBatch!, // Use the selected batch ID
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Class updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void updateValueMajor(int value) {
    _valueMajor = value;
  }

  void updateValueBatch(int value) {
    _valueBatch = value;
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageClass,
        keyValue: keyWordClass,
        filterSearch: filterClass,
      ),
      'class_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('class_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteClassBehaviorSubject.close();
    _listBatchesBehaviorSubject.close();
    _listClassSubject.close();
    _listMajorBehaviorSubject.close();
    _keyWordClassBehaviorSubject.close();
    _filterBatchBehaviorSubject.close();
    _filterMajorBehaviorSubject.close();
    await saveKeyWord();
  }
}
