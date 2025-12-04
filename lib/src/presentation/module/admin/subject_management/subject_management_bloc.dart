import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/major/fetch_major_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/create_subject_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/delete_subject_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/fetch_subject_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/update_subject_usecase.dart';
import 'package:rxdart/rxdart.dart';

class SubjectManagementBloc {
  final CreateSubjectUsecase _createSubjectUsecase;
  final UpdateSubjectUsecase _updateSubjectUsecase;
  final DeleteSubjectUsecase _deleteSubjectUsecase;
  final FetchMajorDataUsecase _fetchMajorDataUsecase;
  final FetchSubjectDataUsecase _fetchSubjectDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  SubjectManagementBloc(
    this._createSubjectUsecase,
    this._deleteSubjectUsecase,
    this._updateSubjectUsecase,
    this._fetchMajorDataUsecase,
    this._fetchSubjectDataUsecase,
    this._keyWordSearch,
  );
  final _listSubjectBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<SubjectEntity>>>();
  Stream<BaseEntity<PaginatedEntity<SubjectEntity>>> get listSubjectStream =>
      _listSubjectBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteSubjectBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteSubjectStream =>
      _notificationDeleteSubjectBehaviorSubject.stream;
  final _listMajorBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<MajorEntity>>>();
  Stream<BaseEntity<PaginatedEntity<MajorEntity>>> get listMajorStream =>
      _listMajorBehaviorSubject.stream;
  // Key word search
  final _keyWordSubjectBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get keyWordSubjectStream =>
      _keyWordSubjectBehaviorSubject.stream;
  final _filterMajorBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterMajorStream => _filterMajorBehaviorSubject.stream;
  int? _valueMajor;
  String? keyWordSubject;
  int? perPageSubject;
  int? pageSubject;
  Map<String, dynamic>? filterSubject;

  void initBloc() async {
    perPageSubject = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageSubject = keyWord.currentPage;
      keyWordSubject = keyWord.keyValue;
      filterSubject = keyWord.filterSearch;
      updateKeyWordSubjectStream(keyWordSubject);
      updateFilterMajorStream(filterSubject?['major_id'] as int?);
    }
    await Future.wait([fetchSubjectData(), fetchAllMajorData()]);
  }

  Future<void> fetchSubjectData() async {
    final data = await _fetchSubjectDataUsecase.execute(
      SearchParamsEntity(
        query: keyWordSubject,
        perPage: perPageSubject,
        page: pageSubject,
        filters: filterSubject,
      ),
    );
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listSubjectBehaviorSubject.add(data);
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

  Future<void> fetchAllSubjectData() async {
    final data = await _fetchSubjectDataUsecase.execute(SearchParamsEntity());
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listSubjectBehaviorSubject.add(data);
    }
  }

  void updateKeywordSubject(String keyword) async {
    keyWordSubject = keyword;
    pageSubject = 1;
    await fetchSubjectData();
  }

  void updatePageSubject(int page) async {
    pageSubject = page;
    await fetchSubjectData();
  }

  void updatePerPageSubject(int perPage) async {
    perPageSubject = perPage;
    await fetchSubjectData();
  }

  void updateFilterSubject(int? majorID) async {
    filterSubject = {"major_id": majorID};
    pageSubject = 1;
    await fetchSubjectData();
  }

  void updateKeyWordSubjectStream(String? keyword) =>
      _keyWordSubjectBehaviorSubject.add(keyword);
  void updateFilterMajorStream(int? keyword) =>
      _filterMajorBehaviorSubject.add(keyword);

  Future<BaseEntity> createSubject(String nameSubject, int credit) async {
    final result = await _createSubjectUsecase.execute(
      nameSubject,
      credit,
      _valueMajor!,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Major created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void updateValueMajor(int value) {
    _valueMajor = value;
  }

  Future<BaseEntity> updateSubject(
    int idSubject,
    String nameSubject,
    int credit,
  ) async {
    final result = await _updateSubjectUsecase.execute(
      idSubject,
      nameSubject,
      credit,
      _valueMajor!,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Subject updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteSubject(int id) async {
    final result = await _deleteSubjectUsecase.execute(id);
    if (result.success == true) {
      _notificationDeleteSubjectBehaviorSubject.add(
        "Subject deleted successfully",
      );
    } else {
      _notificationDeleteSubjectBehaviorSubject.add(result.message);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteSubjectBehaviorSubject.add(null);
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageSubject,
        keyValue: keyWordSubject,
        filterSearch: filterSubject,
      ),
      'subject_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('subject_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteSubjectBehaviorSubject.close();
    _listMajorBehaviorSubject.close();
    _listSubjectBehaviorSubject.close();
    _keyWordSubjectBehaviorSubject.close();
    _filterMajorBehaviorSubject.close();
    await saveKeyWord();
  }
}
