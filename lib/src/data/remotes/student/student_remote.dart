import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/student_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:educheck_web/src/data/remotes/student/requests/student_request.dart';
import 'package:retrofit/retrofit.dart';
part 'student_remote.g.dart';

@RestApi()
abstract class StudentRemote {
  factory StudentRemote(Dio dio) =>
      _StudentRemote(dio, baseUrl: Environment.baseUrl);
  @GET('students')
  Future<BaseResponse<PaginatedResponse<StudentModel>>> fetchStudentData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[major_id]') int? majorId,
    @Query('filters[classes_id]') int? classId,
  );
  @POST('students')
  Future<BaseResponse<StudentModel>> createSubject(
    @Body() StudentRequest studentRequest,
  );
  @PUT('students/{id}')
  Future<BaseResponse> updateSubject(
    @Path() int id,
    @Body() StudentRequest stuendenRequest,
  );
  @DELETE('students/{id}')
  Future<BaseResponse> deleteStudent(@Path() int id);
}
