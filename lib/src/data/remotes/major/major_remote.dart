import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/major_model.dart';
import 'package:educheck_web/src/data/remotes/major/requests/major_request.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:retrofit/retrofit.dart';

part 'major_remote.g.dart';

@RestApi()
abstract class MajorRemote {
  factory MajorRemote(Dio dio) =>
      _MajorRemote(dio, baseUrl: Environment.baseUrl);
  @GET('majors')
  Future<BaseResponse<PaginatedResponse<MajorModel>>> fetchMajorData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[department_id]') int? departmentId,
  );
  @POST('majors')
  Future<BaseResponse<MajorModel>> createMajor(
    @Body() MajorRequest majorRequest,
  );
  @DELETE('majors/{id}')
  Future<BaseResponse> deleteMajor(@Path() int id);
  @PUT('majors/{id}')
  Future<BaseResponse> updateMajor(
    @Path() int id,
    @Body() MajorRequest majorRequest,
  );
}
