import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/models/class_model.dart';
import 'package:educheck_web/src/data/remotes/class/requests/class_request.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:retrofit/retrofit.dart';

part 'class_remote.g.dart';

@RestApi()
abstract class ClassRemote {
  factory ClassRemote(Dio dio) =>
      _ClassRemote(dio, baseUrl: Environment.baseUrl);

  @GET("/classes")
  Future<BaseResponse<PaginatedResponse<ClassModel>>> fetchClassData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[major_id]') int? majorId,
    @Query('filters[batch_id]') int? batchId,
  );

  @POST("/classes")
  Future<BaseResponse<ClassModel>> createClass(@Body() ClassRequest request);

  @DELETE("/classes/{id}")
  Future<BaseResponse> deleteClass(@Path("id") int id);

  @PUT("/classes/{id}")
  Future<BaseResponse<ClassModel>> updateClass(
    @Path("id") int id,
    @Body() ClassRequest request,
  );
}
