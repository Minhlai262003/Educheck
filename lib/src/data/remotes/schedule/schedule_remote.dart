import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/schedule_model.dart';
import 'package:educheck_web/src/data/models/student_schedule_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/schedule/requests/schedule_request.dart';
import 'package:retrofit/retrofit.dart';

part 'schedule_remote.g.dart';

@RestApi()
abstract class ScheduleRemote {
  factory ScheduleRemote(Dio dio) =>
      _ScheduleRemote(dio, baseUrl: Environment.baseUrl);

  @POST('schedules/{subjectOffer}')
  Future<BaseResponse> createSchedule(
    @Path('subjectOffer') int subjectOffer,
    @Body() ScheduleRequest scheduleRequest,
  );
  @DELETE('schedules/{id}')
  Future<BaseResponse> deleteSchedule(@Path() int id);
  @PUT('schedules/{id}')
  Future<BaseResponse> updatedeleteSchedule(
    @Path() int id,
    @Body() ScheduleRequest scheduleRequest,
  );
  @GET('schedules/periods-available')
  Future<BaseResponse<List<int>>> getAvailablePeriods(
    @Query('room_id') int rommId,
    @Query('date') String date,
  );
  @GET('schedules/me')
  Future<BaseResponse<List<ScheduleModel>>> fetchSchedulesData(
    // Changed from @Path to @Query and made parameters nullable
    @Query('from_date') String? fromDate,
    @Query('to_date') String? toDate,
  );
  @POST('schedules/{id}/qr-code')
  Future<BaseResponse<String>> fetchScheduleQrCode(@Path('id') int scheduleId);
  @GET('schedules/{id}/students')
  Future<BaseResponse<List<StudentScheduleModel>>> fetchStudentScheduleData(
    @Path('id') int scheduleId,
  );
}
