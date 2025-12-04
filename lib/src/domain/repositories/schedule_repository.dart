import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';

abstract class ScheduleRepository {
  Future<BaseEntity> createScheduleSingleDay(
    int subjectOfferID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? date,
  );
  Future<BaseEntity> createScheduleMultipleDays(
    int subjectOfferID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? startDate,
    String? endDate,
    int? weekday,
  );
  Future<BaseEntity> deleteSchedule(int id);
  Future<BaseEntity> updateSchedule(
    int scheduleID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? date,
  );
  Future<BaseEntity<List<int>>> getAvailablePeriods(int rommId, String date);
  Future<BaseEntity<List<ScheduleEntity>>> fetchSchedulesData({
    required String? fromDate,
    required String? toDate,
  });
  Future<BaseEntity<String>> fetchScheduleQrCode(int scheduleId);
  Future<BaseEntity<List<StudentScheduleEntity>>> fetchStudentScheduleData(
    int scheduleId,
  );
}
