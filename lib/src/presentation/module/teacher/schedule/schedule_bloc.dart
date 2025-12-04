import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_schedule_data_usecase.dart';
import 'package:rxdart/rxdart.dart';

class ScheduleBloc {
  final FetchScheduleDataUsecase _fetchScheduleDataUsecase;

  ScheduleBloc(this._fetchScheduleDataUsecase);

  // Stream controllers
  final _scheduleBehaviorSubject = BehaviorSubject<List<ScheduleEntity>>();
  Stream<List<ScheduleEntity>> get scheduleStream =>
      _scheduleBehaviorSubject.stream;

  // Notification stream controller
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;

  // Loading state stream
  final _loadingBehaviorSubject = BehaviorSubject<bool>.seeded(false);
  Stream<bool> get loadingStream => _loadingBehaviorSubject.stream;

  // Fetch schedules for a date range
  Future<void> fetchSchedules({String? fromDate, String? toDate}) async {
    try {
      _loadingBehaviorSubject.add(true);

      final result = await _fetchScheduleDataUsecase.execute(
        fromDate: fromDate,
        toDate: toDate,
      );

      if (result.success == true && result.data != null) {
        _scheduleBehaviorSubject.add(result.data!);
      } else {
        // Add empty list on failure
        _scheduleBehaviorSubject.add([]);

        // Add error notification
        _notificationBehaviorSubject.add(
          result.message ?? "Failed to load schedules",
        );
      }
    } catch (e) {
      // Handle exception
      _scheduleBehaviorSubject.add([]);
      _notificationBehaviorSubject.add("Error: ${e.toString()}");
    } finally {
      _loadingBehaviorSubject.add(false);
    }
  }

  /// Clear any active notification
  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
  }

  /// Clean up resources when bloc is no longer needed
  void dispose() {
    _scheduleBehaviorSubject.close();
    _notificationBehaviorSubject.close();
    _loadingBehaviorSubject.close();
  }
}
