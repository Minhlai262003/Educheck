import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/teacher_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:educheck_web/src/data/remotes/teacher/requests/teacher_request.dart';
import 'package:educheck_web/src/data/remotes/teacher/requests/grade_request.dart';
import 'package:retrofit/retrofit.dart';

part 'teacher_remote.g.dart';

@RestApi()
abstract class TeacherRemote {
  factory TeacherRemote(Dio dio) =>
      _TeacherRemote(dio, baseUrl: Environment.baseUrl);

  @GET('teachers')
  Future<BaseResponse<PaginatedResponse<TeacherModel>>> fetchTeacherData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[department_id]') int? departmentId,
  );
  @POST('teachers')
  Future<BaseResponse<TeacherModel>> createTeacher(
    @Body() TeacherRequest teacherRequest,
  );
  @PUT('teachers/{id}')
  Future<BaseResponse> updateTeacher(
    @Path() int id,
    @Body() TeacherRequest teacherRequest,
  );
  @DELETE('teachers/{id}')
  Future<BaseResponse> deleteTeacher(@Path() int id);

  @POST('teachers/{scheduleId}/student/{studentId}')
  Future<BaseResponse> markAttendanceStudent(
    @Path('scheduleId') int scheduleId,
    @Path('studentId') int studentId,
  );

  @POST('teachers/subject-offer/{subjectOffer}/student/{student}')
  Future<BaseResponse> updateStudentGrade(
    @Path('subjectOffer') int subjectOfferId,
    @Path('student') int studentId,
    @Body() GradeRequest request,
  );
}
