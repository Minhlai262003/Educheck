import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';
import 'package:educheck_web/src/domain/usecases/login/logout_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_student_schedule_data_usecase.dart';
import 'package:educheck_web/src/presentation/services/navigation_service.dart';
import 'package:rxdart/rxdart.dart';

class HomeBlocTeacher {
  final LogoutUseCase _logoutUseCase;
  final NavigationService _navigationService;
  final FetchStudentScheduleDataUsecase _fetchStudentScheduleDataUsecase;
  HomeBlocTeacher(
    this._logoutUseCase,
    this._navigationService,
    this._fetchStudentScheduleDataUsecase,
  );

  final _pageIndexBehaviorSubject = BehaviorSubject<int>.seeded(0);
  Stream<int> get pageIndexStream => _pageIndexBehaviorSubject.stream;

  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;

  final _statusSideBarBehaviorSubject = BehaviorSubject<bool>.seeded(true);
  Stream<bool> get statusSideBarStream => _statusSideBarBehaviorSubject.stream;
  final _studentScheduleDataBehaviorSubject =
      BehaviorSubject<BaseEntity<List<StudentScheduleEntity>>>();
  Stream<BaseEntity<List<StudentScheduleEntity>>>
  get studentScheduleDataStream => _studentScheduleDataBehaviorSubject.stream;
  final _listPageScheduleBehaviorSubject = BehaviorSubject<List<int>>();
  Stream<List<int>> get listPageScheduleStream =>
      _listPageScheduleBehaviorSubject.stream;
  // Model Page
  final _currentScheduleBehaviorSubject =
      BehaviorSubject<ScheduleEntity?>.seeded(null);
  Stream<ScheduleEntity?> get currentScheduleStream =>
      _currentScheduleBehaviorSubject.stream;
  static const indexSchedulePage = 1;
  static const indexScheduleDetail = 3;
  static const indexGenerateQRPage = 4;
  static const indexRollCallPage = 5;
  static const indexSubjectOffer = 2;
  final List<int> _listPageSchedule = [
    indexSchedulePage,
    indexScheduleDetail,
    indexGenerateQRPage,
    indexRollCallPage,
  ];
  Future<void> fetchStudentScheduleData(int scheduleId) async {
    final result = await _fetchStudentScheduleDataUsecase.execute(scheduleId);
    if (result.success == true) {
      _studentScheduleDataBehaviorSubject.add(result);
    } else {
      _studentScheduleDataBehaviorSubject.addError(
        result.message ?? 'Error fetching student schedule data',
      );
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
  }

  void updatePageIndex(int pageIndex) {
    _pageIndexBehaviorSubject.add(pageIndex);
  }

  void navigateToScheduleDetail(ScheduleEntity schedule) {
    _currentScheduleBehaviorSubject.add(schedule);
    _pageIndexBehaviorSubject.add(indexScheduleDetail);
  }

  void navigateToSchedulePage() {
    _currentScheduleBehaviorSubject.add(null);
    _pageIndexBehaviorSubject.add(indexSchedulePage);
  }

  void navigateToRollCallPage() {
    _pageIndexBehaviorSubject.add(indexRollCallPage);
  }

  void navigateToSubectOffer() {
    _pageIndexBehaviorSubject.add(indexSubjectOffer);
  }

  void navigateToGeneratePage() {
    _pageIndexBehaviorSubject.add(indexGenerateQRPage);
  }

  void navigateToProfilePage() {
    _pageIndexBehaviorSubject.add(6);
  }

  void dispose() {
    _pageIndexBehaviorSubject.close();
    _notificationBehaviorSubject.close();
  }

  void changeStatusSideBar() {
    final current = _statusSideBarBehaviorSubject.value;
    _statusSideBarBehaviorSubject.add(!current);
  }

  Future<void> logout() async {
    final result = await _logoutUseCase.execute();

    if (result.success == true) {
      // Navigate to login page on successful logout
      updatePageIndex(0);
      await _navigationService.navigateToLoginPage();
    } else {
      // Show error notification if logout fails
      _notificationBehaviorSubject.add(result.message);
    }
  }

  void updateListPageSchedule() {
    _listPageScheduleBehaviorSubject.add(_listPageSchedule);
  }

  void initHomeBloc() {
    updateListPageSchedule();
  }
}
