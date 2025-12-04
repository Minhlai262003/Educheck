import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_student_schedule_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/mark_attendance_student_usecase.dart';
import 'package:rxdart/rxdart.dart';

class RollCallBloc {
  final FetchStudentScheduleDataUsecase _fetchStudentScheduleDataUsecase;
  final MarkAttendanceStudentUsecase _markAttendanceStudentUsecase;
  RollCallBloc(
    this._fetchStudentScheduleDataUsecase,
    this._markAttendanceStudentUsecase,
  );

  final _studentScheduleDataBehaviorSubject =
      BehaviorSubject<BaseEntity<List<StudentScheduleEntity>>>();
  Stream<BaseEntity<List<StudentScheduleEntity>>>
  get studentScheduleDataStream => _studentScheduleDataBehaviorSubject.stream;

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

  Future<void> markAttendanceStudent(int scheduleId, int studentId) async {
    final result = await _markAttendanceStudentUsecase.execute(
      scheduleId,
      studentId,
    );
    if (result.success == true) {
      await fetchStudentScheduleData(scheduleId);
    } else {
      throw Exception(result.message ?? 'Error marking attendance for student');
    }
  }

  void dispose() {
    _studentScheduleDataBehaviorSubject.close();
  }
}
