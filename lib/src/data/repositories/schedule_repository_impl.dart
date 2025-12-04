import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/schedule/requests/schedule_request.dart';
import 'package:educheck_web/src/data/remotes/schedule/schedule_remote.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';
import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleRemote _scheduleRemote;
  ScheduleRepositoryImpl(this._scheduleRemote);

  @override
  Future<BaseEntity> createScheduleMultipleDays(
    int subjectOfferID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? startDate,
    String? endDate,
    int? weekday,
  ) async {
    try {
      final createScheduleResponse = await _scheduleRemote.createSchedule(
        subjectOfferID,
        ScheduleRequest(
          roomId: roomID,
          repeat: 2,
          fromPeriod: fromPeriod,
          toPeriod: toPeriod,
          endDate: endDate,
          startDate: startDate,
          weekday: weekday,
        ),
      );
      return BaseEntity(
        null,
        createScheduleResponse.success,
        createScheduleResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> createScheduleSingleDay(
    int subjectOfferID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? date,
  ) async {
    try {
      final createScheduleResponse = await _scheduleRemote.createSchedule(
        subjectOfferID,
        ScheduleRequest(
          roomId: roomID,
          date: date,
          repeat: 0,
          fromPeriod: fromPeriod,
          toPeriod: toPeriod,
        ),
      );
      return BaseEntity(
        null,
        createScheduleResponse.success,
        createScheduleResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteSchedule(int id) async {
    try {
      final deleteResponse = await _scheduleRemote.deleteSchedule(id);
      return BaseEntity(null, deleteResponse.success, deleteResponse.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> updateSchedule(
    int scheduleID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? date,
  ) async {
    try {
      final updateResponse = await _scheduleRemote.updatedeleteSchedule(
        scheduleID,
        ScheduleRequest(
          roomId: roomID,
          fromPeriod: fromPeriod,
          toPeriod: toPeriod,
          date: date,
        ),
      );
      return BaseEntity(null, updateResponse.success, updateResponse.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<List<int>>> getAvailablePeriods(
    int rommId,
    String date,
  ) async {
    try {
      final response = await _scheduleRemote.getAvailablePeriods(rommId, date);
      return BaseEntity(response.data, response.success, response.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<List<ScheduleEntity>>> fetchSchedulesData({
    required String? fromDate,
    required String? toDate,
  }) async {
    try {
      final response = await _scheduleRemote.fetchSchedulesData(
        fromDate,
        toDate,
      );

      return BaseEntity<List<ScheduleEntity>>(
        response.data?.map((model) => model.toEntity()).toList(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<String>> fetchScheduleQrCode(int scheduleId) async {
    try {
      final response = await _scheduleRemote.fetchScheduleQrCode(scheduleId);

      return BaseEntity<String>(
        response.data,
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<List<StudentScheduleEntity>>> fetchStudentScheduleData(
    int scheduleId,
  ) async {
    try {
      final response = await _scheduleRemote.fetchStudentScheduleData(
        scheduleId,
      );

      return BaseEntity<List<StudentScheduleEntity>>(
        response.data?.map((model) => model.toEntity()).toList(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}
