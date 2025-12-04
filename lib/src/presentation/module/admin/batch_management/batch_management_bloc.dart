import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/batch/create_batch_usecase.dart';
import 'package:educheck_web/src/domain/usecases/batch/delete_batch_usecase.dart';
import 'package:educheck_web/src/domain/usecases/batch/fetch_batch_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/batch/update_batch_usecase.dart';
import 'package:rxdart/rxdart.dart';

class BatchManagementBloc {
  final CreateBatchUsecase _createBatchUsecase;
  final DeleteBatchUsecase _deleteBatchUsecase;
  final UpdateBatchUsecase _updateBatchUsecase;
  final FetchBatchDataUsecase _fetchBatchDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  BatchManagementBloc(
    this._createBatchUsecase,
    this._deleteBatchUsecase,
    this._updateBatchUsecase,
    this._fetchBatchDataUsecase,
    this._keyWordSearch,
  );
  final _listBatchesBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<BatchEntity>>>();
  Stream<BaseEntity<PaginatedEntity<BatchEntity>>> get listBatchesStream =>
      _listBatchesBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteBatchBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteBatchStream =>
      _notificationDeleteBatchBehaviorSubject.stream;
  //keyword search
  final _keyWordBatchBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordBatchStream => _keyWordBatchBehaviorSubject.stream;
  String? keyWordBatch;
  int? perPageBatch;
  int? pageBatch;

  void initBatchPage() async {
    perPageBatch = 10;
    final keyword = await getKeyWord();
    if (keyword != null) {
      pageBatch = keyword.currentPage;
      keyWordBatch = keyword.keyValue;
      updateKeyWordBatchStream(keyWordBatch);
    } else {
      pageBatch = 1;
    }

    await fetchDataBatches();
  }

  Future<BaseEntity> createBatch(String name) async {
    final result = await _createBatchUsecase.execute(name);
    if (result.success == true) {
      _notificationBehaviorSubject.add("Batch created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteBatch(int id) async {
    final result = await _deleteBatchUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteBatchBehaviorSubject.add("Batch deleted successfully");
    } else {
      _notificationDeleteBatchBehaviorSubject.add(result.message);
    }
  }

  Future<BaseEntity> updateBatch(int id, String name) async {
    final result = await _updateBatchUsecase.execute(id, name);
    if (result.success == true) {
      _notificationBehaviorSubject.add("Batch updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  //batch
  Future<void> fetchDataBatches() async {
    final batches = await _fetchBatchDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordBatch,
        perPage: perPageBatch,
        page: pageBatch,
      ),
    );
    if (batches.success == false) {
      _notificationBehaviorSubject.add(batches.message);
    } else {
      _listBatchesBehaviorSubject.add(batches);
    }
  }

  Future<void> fetchAllDataBatches() async {
    final batches = await _fetchBatchDataUsecase.execute(SearchParamsEntity());
    if (batches.success == false) {
      _notificationBehaviorSubject.add(batches.message);
    } else {
      _listBatchesBehaviorSubject.add(batches);
    }
  }

  void updateKeywordBatch(String keyword) async {
    keyWordBatch = keyword;
    pageBatch = 1;
    await fetchDataBatches();
  }

  void updatePageBatch(int page) async {
    pageBatch = page;
    await fetchDataBatches();
  }

  void updatePerPageBatch(int perPage) async {
    perPageBatch = perPage;
    await fetchDataBatches();
  }

  void updateKeyWordBatchStream(String? keyword) =>
      _keyWordBatchBehaviorSubject.add(keyword);
  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteBatchBehaviorSubject.add(null);
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(currentPage: pageBatch, keyValue: keyWordBatch),
      'batch_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('batch_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteBatchBehaviorSubject.close();
    _listBatchesBehaviorSubject.close();
    _keyWordBatchBehaviorSubject.close();
    await saveKeyWord();
  }
}
