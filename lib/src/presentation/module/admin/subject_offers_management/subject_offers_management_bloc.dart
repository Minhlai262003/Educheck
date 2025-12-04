import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/class/fetch_class_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/fetch_semester_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/fetch_subject_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/create_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_subject_offers_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/update_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/delete_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/fetch_teacher_data_usecase.dart';
import 'package:rxdart/rxdart.dart';

class SubjectOffersManagementBloc {
  final CreateSubjectOfferUseCase _createSubjectOfferUseCase;
  final UpdateSubjectOfferUseCase _updateSubjectOfferUseCase;
  final DeleteSubjectOfferUseCase _deleteSubjectOfferUseCase;
  final FetchSubjectDataUsecase _fetchSubjectDataUsecase;
  final FetchSubjectOffersDataUseCase _fetchSubjectOffersDataUseCase;
  final FetchSemesterDataUsecase _fetchSemesterDataUsecase;
  final FetchClassDataUsecase _fetchClassDataUsecase;
  final FetchTeacherDataUsecase _fetchTeacherDataUsecase;
  final KeyWordSearchManagement _keyWordSearch;
  SubjectOffersManagementBloc(
    this._createSubjectOfferUseCase,
    this._updateSubjectOfferUseCase,
    this._deleteSubjectOfferUseCase,
    this._fetchSubjectDataUsecase,
    this._fetchSubjectOffersDataUseCase,
    this._fetchSemesterDataUsecase,
    this._fetchClassDataUsecase,
    this._fetchTeacherDataUsecase,
    this._keyWordSearch,
  );
  final _listSubjectOfferBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<SubjectOffersEntity>>>();
  Stream<BaseEntity<PaginatedEntity<SubjectOffersEntity>>>
  get listSubjectOfferStream => _listSubjectOfferBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteSubjectOfferBehaviorSubject =
      BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteSubjectOfferStream =>
      _notificationDeleteSubjectOfferBehaviorSubject.stream;
  final _listSubjectBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<SubjectEntity>>>();
  Stream<BaseEntity<PaginatedEntity<SubjectEntity>>> get listSubjectStream =>
      _listSubjectBehaviorSubject.stream;
  final _listSemesterBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<SemesterEntity>>>();
  Stream<BaseEntity<PaginatedEntity<SemesterEntity>>> get listSemesterStream =>
      _listSemesterBehaviorSubject.stream;
  final _listClassSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<ClassEntity>>>();
  Stream<BaseEntity<PaginatedEntity<ClassEntity>>> get listClassStream =>
      _listClassSubject.stream;
  final _listTeacherBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<TeacherEntity>>>();
  Stream<BaseEntity<PaginatedEntity<TeacherEntity>>> get listTeacherStream =>
      _listTeacherBehaviorSubject.stream;

  // Key word search
  final _filterSubjectBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterSubjectStream => _filterSubjectBehaviorSubject.stream;
  final _filterSemesterBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterSemesterStream =>
      _filterSemesterBehaviorSubject.stream;
  final _filterClassBehaviorSubject = BehaviorSubject<int?>.seeded(null);
  Stream<int?> get filterClassStream => _filterClassBehaviorSubject.stream;
  int? valueSubject;
  int? valueClass;
  int? valueSemester;
  int? valueTeacher;
  String? keyWordSubjectOffer;
  int? perPageSubjectOffer;
  int? pageSubjectOffer;
  Map<String, dynamic>? filterSubjectOffer;

  void initBloc() async {
    perPageSubjectOffer = 10;
    final keyWord = await getKeyWord();
    if (keyWord != null) {
      pageSubjectOffer = keyWord.currentPage;
      keyWordSubjectOffer = keyWord.keyValue;
      filterSubjectOffer = keyWord.filterSearch;

      updateFilterSubjectStream(filterSubjectOffer?['subject_id'] as int?);
      updateFilterSemesterStream(filterSubjectOffer?['semester_id'] as int?);

      updateFilterClassStream(filterSubjectOffer?['classes_id'] as int?);
    } else {
      pageSubjectOffer = 1;
    }
    await Future.wait([
      fetchSubjectOfferData(),
      fetchAllSubjectData(),
      fetchAllSemesterData(),
      fetchAllClassData(),
      fetchAllTeacherData(),
    ]);
  }

  Future<void> fetchAllTeacherData() async {
    final data = await _fetchTeacherDataUsecase.execute(SearchParamsEntity());
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listTeacherBehaviorSubject.add(data);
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

  Future<void> fetchAllSemesterData() async {
    final data = await _fetchSemesterDataUsecase.execute(SearchParamsEntity());
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listSemesterBehaviorSubject.add(data);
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

  Future<void> fetchSubjectOfferData() async {
    final subjectOffers = await _fetchSubjectOffersDataUseCase.execute(
      SearchParamsEntity(
        perPage: perPageSubjectOffer,
        page: pageSubjectOffer,
        filters: filterSubjectOffer,
      ),
    );
    if (subjectOffers.success == false) {
      _notificationBehaviorSubject.add(subjectOffers.message);
    } else {
      _listSubjectOfferBehaviorSubject.add(subjectOffers);
    }
  }

  Future<void> fetchAllSubjectOfferData() async {
    final subjectOffers = await _fetchSubjectOffersDataUseCase.execute(
      SearchParamsEntity(),
    );
    if (subjectOffers.success == false) {
      _notificationBehaviorSubject.add(subjectOffers.message);
    } else {
      _listSubjectOfferBehaviorSubject.add(subjectOffers);
    }
  }

  void updateKeywordSubjectOffer(String keyword) async {
    keyWordSubjectOffer = keyword;
    pageSubjectOffer = 1;
    await fetchSubjectOfferData();
  }

  void updatePageSubjectOffer(int page) async {
    pageSubjectOffer = page;
    await fetchSubjectOfferData();
  }

  void updatePerPageSubjectOffer(int perPage) async {
    perPageSubjectOffer = perPage;
    await fetchSubjectOfferData();
  }

  void updateFilterSubjectOffer(
    int? subjectID,
    int? semesterID,
    int? classID,
  ) async {
    filterSubjectOffer = {
      "subject_id": subjectID,
      "semester_id": semesterID,
      "classes_id": classID,
    };
    pageSubjectOffer = 1;
    await fetchSubjectOfferData();
  }

  void updateFilterSubjectStream(int? keyword) =>
      _filterSubjectBehaviorSubject.add(keyword);
  void updateFilterSemesterStream(int? keyword) =>
      _filterSemesterBehaviorSubject.add(keyword);
  void updateFilterClassStream(int? keyword) =>
      _filterClassBehaviorSubject.add(keyword);

  Future<BaseEntity> createSubjectOffer(SubjectOffersEntity entity) async {
    final result = await _createSubjectOfferUseCase.execute(
      SubjectOffersEntity(
        id: null,
        teacher: TeacherEntity(id: valueTeacher),
        subject: SubjectEntity(
          id: valueSubject,
          name: null,
          credit: null,
          major: null,
          createdAt: null,
          updatedAt: null,
        ),
        classes: ClassEntity(
          id: valueClass,
          name: null,
          major: null,
          batch: null,
          createdAt: null,
          updatedAt: null,
        ),
        semester: SemesterEntity(
          id: valueSemester,
          name: null,
          startDate: null,
          endDate: null,
          batch: null,
          createdAt: null,
          updatedAt: null,
        ),
        startDate: entity.startDate,
        endDate: entity.endDate,
        createdAt: null,
        updatedAt: null,
      ),
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Subject offer created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<BaseEntity> updateSubjectOffer(SubjectOffersEntity entity) async {
    final result = await _updateSubjectOfferUseCase.execute(
      SubjectOffersEntity(
        id: entity.id,
        teacher: TeacherEntity(id: valueTeacher),
        subject: SubjectEntity(
          id: valueSubject,
          name: null,
          credit: null,
          major: null,
          createdAt: null,
          updatedAt: null,
        ),
        classes: ClassEntity(
          id: valueClass,
          name: null,
          major: null,
          batch: null,
          createdAt: null,
          updatedAt: null,
        ),
        semester: SemesterEntity(
          id: valueSemester,
          name: null,
          startDate: null,
          endDate: null,
          batch: null,
          createdAt: null,
          updatedAt: null,
        ),
        startDate: entity.startDate,
        endDate: entity.endDate,
        createdAt: null,
        updatedAt: null,
      ),
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Subject offer updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteSubjectOffer(int id) async {
    final result = await _deleteSubjectOfferUseCase.execute(id);
    if (result.success == true) {
      _notificationDeleteSubjectOfferBehaviorSubject.add(
        "Subject offer deleted successfully",
      );
    } else {
      _notificationDeleteSubjectOfferBehaviorSubject.add(result.message);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteSubjectOfferBehaviorSubject.add(null);
  }

  void updateValueSubject(int value) {
    valueSubject = value;
  }

  void updateValueClass(int value) {
    valueClass = value;
  }

  void updateValueSemester(int value) {
    valueSemester = value;
  }

  void updateValueTeacher(int value) {
    valueTeacher = value;
  }

  Future<void> saveKeyWord() async {
    await _keyWordSearch.saveKeyWord(
      KeyWordEntity(
        currentPage: pageSubjectOffer,
        keyValue: keyWordSubjectOffer,
        filterSearch: filterSubjectOffer,
      ),
      'subject_offer_keyword',
    );
  }

  Future<KeyWordEntity?> getKeyWord() async {
    return await _keyWordSearch.getKeyWord('subject_offer_keyword');
  }

  void dispose() async {
    _notificationBehaviorSubject.close();
    _notificationDeleteSubjectOfferBehaviorSubject.close();
    _listClassSubject.close();
    _listSemesterBehaviorSubject.close();
    _listSubjectBehaviorSubject.close();
    _listSubjectOfferBehaviorSubject.close();
    _listTeacherBehaviorSubject.close();
    _filterClassBehaviorSubject.close();
    _filterSemesterBehaviorSubject.close();
    _filterSubjectBehaviorSubject.close();
    await saveKeyWord();
  }
}
