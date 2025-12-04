import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/room_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/usecases/room/fetch_room_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/create_schedule_multiple_days_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/create_schedule_single_day_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/delete_schedule_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/get_available_periods_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/update_schedule_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_schedule_subject_offer_usecase.dart';
import 'package:rxdart/rxdart.dart';

class ScheduleBloc {
  final FetchScheduleSubjectOfferUsecase _fetchScheduleSubjectOfferUsecase;
  final CreateScheduleSingleDayUsecase _createScheduleSingleDayUsecase;
  final CreateScheduleMultipleDaysUsecase _createScheduleMultipleDaysUsecase;
  final FetchRoomDataUsecase _fetchRoomDataUsecase;
  final DeleteScheduleUsecase _deleteScheduleUsecase;
  final UpdateScheduleUsecase _updateScheduleUsecase;
  final GetAvailablePeriodsUsecase _getAvailablePeriodsUsecase;
  ScheduleBloc(
    this._fetchScheduleSubjectOfferUsecase,
    this._createScheduleSingleDayUsecase,
    this._createScheduleMultipleDaysUsecase,
    this._fetchRoomDataUsecase,
    this._deleteScheduleUsecase,
    this._updateScheduleUsecase,
    this._getAvailablePeriodsUsecase,
  );
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  final _notificationDeleteBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationDeleteStream =>
      _notificationDeleteBehaviorSubject.stream;
  final _listScheduleBehaviorSubject =
      BehaviorSubject<BaseEntity<List<ScheduleSubjectOfferEntity>>>();
  Stream<BaseEntity<List<ScheduleSubjectOfferEntity>>> get listScheduleStream =>
      _listScheduleBehaviorSubject.stream;
  final _listRoomBehaviorSubject =
      BehaviorSubject<BaseEntity<PaginatedEntity<RoomEntity>>>();
  Stream<BaseEntity<PaginatedEntity<RoomEntity>>> get listRoomStream =>
      _listRoomBehaviorSubject.stream;
  final _listAvailablePeriodsBehaviorSubject =
      BehaviorSubject<BaseEntity<List<int>>>();
  Stream<BaseEntity<List<int>>> get listAvailablePeriodsStream =>
      _listAvailablePeriodsBehaviorSubject.stream;
  Future<void> fetchScheduleData(int id) async {
    final data = await _fetchScheduleSubjectOfferUsecase.execute(id);
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listScheduleBehaviorSubject.add(data);
    }
  }

  int? _valueWeekDay;
  int? _valueRoom;

  void updateValueRoom(int id) {
    _valueRoom = id;
  }

  void updateValueWeekDay(int id) {
    _valueWeekDay = id;
  }

  Future<void> fetchRoomData() async {
    final data = await _fetchRoomDataUsecase.execute();
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listRoomBehaviorSubject.add(data);
    }
  }

  Future<BaseEntity> createScheduleSingleDay(
    int subjectOfferID,
    int fromPeriod,
    int toPeriod,
    String date,
  ) async {
    final result = await _createScheduleSingleDayUsecase.execute(
      subjectOfferID,
      _valueRoom,
      fromPeriod,
      toPeriod,
      date,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Schedule created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<BaseEntity> updateSchedule(
    int subjectOfferID,
    int fromPeriod,
    int toPeriod,
    String date,
  ) async {
    final result = await _updateScheduleUsecase.execute(
      subjectOfferID,
      _valueRoom,
      fromPeriod,
      toPeriod,
      date,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Schedule updated successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  Future<void> deleteSchedule(int id) async {
    final result = await _deleteScheduleUsecase.execute(id);

    if (result.success == true) {
      _notificationDeleteBehaviorSubject.add("Schedule deleted successfully");
    } else {
      _notificationDeleteBehaviorSubject.add(result.message);
    }
  }

  Future<BaseEntity> createScheduleMultipleDays(
    int subjectOfferID,
    int fromPeriod,
    int toPeriod,
    String startDate,
    String endDate,
  ) async {
    final result = await _createScheduleMultipleDaysUsecase.execute(
      subjectOfferID,
      _valueRoom,
      fromPeriod,
      toPeriod,
      startDate,
      endDate,
      _valueWeekDay,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Schedule created successfully");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
    _notificationDeleteBehaviorSubject.add(null);
  }

  Future<void> getAvailablePeriods(int roomId, String date) async {
    final result = await _getAvailablePeriodsUsecase.execute(roomId, date);
    if (result.success == true) {
      _listAvailablePeriodsBehaviorSubject.add(result);
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
  }
}
