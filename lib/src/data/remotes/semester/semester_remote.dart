import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/semester_model.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:educheck_web/src/data/remotes/semester/requests/semester_request.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:retrofit/retrofit.dart';

part 'semester_remote.g.dart';

@RestApi()
abstract class SemesterRemote {
  factory SemesterRemote(Dio dio) =>
      _SemesterRemote(dio, baseUrl: Environment.baseUrl);

  @GET('semesters')
  Future<BaseResponse<PaginatedResponse<SemesterModel>>> fetchSemesterData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[batch_id]') int? batchID,
  );

  @POST('semesters')
  Future<BaseResponse<SemesterModel>> createSemester(
    @Body() SemesterRequest semesterRequest,
  );

  @PUT('semesters/{id}')
  Future<BaseResponse<SemesterModel>> updateSemester(
    @Path('id') int id,
    @Body() SemesterRequest semesterRequest,
  );

  @DELETE('semesters/{id}')
  Future<BaseResponse<dynamic>> deleteSemester(@Path('id') int id);
}
