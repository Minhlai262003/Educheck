import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/batch/fetch_batch_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/create_semester_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/delete_semester_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/fetch_semester_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/update_semester_usecase.dart';
import 'package:rxdart/rxdart.dart';

class SemesterManagementBloc {
  final CreateSemesterUsecase _createSemesterUsecase;
  final UpdateSemesterUsecase _updateSemesterUsecase;
  final DeleteSemesterUsecase _deleteSemesterUsecase;
  final FetchSemesterDataUsecase _fetchSemesterDataUsecase;
  final FetchBatchDataUsecase _fetchBatchDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  SemesterManagementBloc(
    this._createSemesterUsecase,
    this._deleteSemesterUsecase,
    this._updateSemesterUsecase,
    this._fetchSemesterDataUsecase,
    this._fetchBatchDataUsecase,
    this._keyWordSearch,
  );
  final _listSemesterBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<SemesterEntity>>>();
  Stream<BaseEntity<PaginatedEntity<SemesterEntity>>> get listSemesterStream =>
      _listSemesterBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteSemesterBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteSemesterStream =>
      _notificationDeleteSemesterBehaviorSubject.stream;
  final _listBatchesBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<BatchEntity>>>();
  Stream<BaseEntity<PaginatedEntity<BatchEntity>>> get listBatchesStream =>
      _listBatchesBehaviorSubject.stream;
  //Key word search
  final _keyWordSemesterBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordSemesterStream =>
      _keyWordSemesterBehaviorSubject.stream;
  final _filterBatchBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterBatchStream => _filterBatchBehaviorSubject.stream;
  int? pageSemester;
  int? perPageSemester;
  String? keyWordSemester;
  Map<String, dynamic>? filterSemester;

  void initBloc() async {
    perPageSemester = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageSemester = keyWord.currentPage;
      keyWordSemester = keyWord.keyValue;
      filterSemester = keyWord.filterSearch;

      updateKeyWordSemesterStream(keyWordSemester);
      updateFilterBatchStream(filterSemester?['batch_id'] as int?);
    } else {
      pageSemester = 1;
    }
    await Future.wait([fetchSemesterData(), fetchAllDataBatches()]);
  }

  Future<void> fetchAllDataBatches() async {
    final batches = await _fetchBatchDataUsecase.execute(SearchParamsEntity());
    if (batches.success == false) {
      _notificationBehaviorSubject.add(batches.message);
    } else {
      _listBatchesBehaviorSubject.add(batches);
    }
  }

  Future<void> fetchSemesterData() async {
    final data = await _fetchSemesterDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordSemester,
        perPage: perPageSemester,
        page: pageSemester,
        filters: filterSemester,
      ),
    );
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listSemesterBehaviorSubject.add(data);
    }
  }

  Future<void> fetchAllSemesterData() async {
    final data = await _fetchSemesterDataUsecase.execute(SearchParamsEntity());
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listSemesterBehaviorSubject.add(data);
    }
  }

  void updateKeywordSemester(String keyword) async {
    keyWordSemester = keyword;
    pageSemester = 1;
    await fetchSemesterData();
  }

  void updatePageSemester(int page) async {
    pageSemester = page;
    await fetchSemesterData();
  }

  void updatePerPageSemester(int perPage) async {
    perPageSemester = perPage;
    await fetchSemesterData();
  }

  void updateFilterSemester(int? batchID) async {
    filterSemester = {"batch_id": batchID};
    pageSemester = 1;
    await fetchSemesterData();
  }

  void updateKeyWordSemesterStream(String? keyword) =>
      _keyWordSemesterBehaviorSubject.add(keyword);
  void updateFilterBatchStream(int? keyword) =>
      _filterBatchBehaviorSubject.add(keyword);
  Future<BaseEntity> createSemester(
    String nameSemester,
    int batchId,
    String startDate,
    String endDate,
  ) async {
    final result = await _createSemesterUsecase.execute(
      nameSemester,
      batchId,
      startDate,
      endDate,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Semester created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<BaseEntity> updateSemester(
    int idSemester,
    String nameSemester,
    int batchId,
    String startDate,
    String endDate,
  ) async {
    final result = await _updateSemesterUsecase.execute(
      idSemester,
      nameSemester,
      batchId,
      startDate,
      endDate,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Semester updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteSemester(int id) async {
    final result = await _deleteSemesterUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteSemesterBehaviorSubject.add(
        "Semester deleted successfully",
      );
    } else {
      _notificationDeleteSemesterBehaviorSubject.add(result.message);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteSemesterBehaviorSubject.add(null);
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageSemester,
        keyValue: keyWordSemester,
        filterSearch: filterSemester,
      ),
      'semester_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('semester_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteSemesterBehaviorSubject.close();
    _listBatchesBehaviorSubject.close();
    _listSemesterBehaviorSubject.close();
    _keyWordSemesterBehaviorSubject.close();
    _filterBatchBehaviorSubject.close();
    await saveKeyWord();
  }
}
