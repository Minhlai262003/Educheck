import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/batch_model.dart';
import 'package:educheck_web/src/data/remotes/batch/requests/batch_request.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:retrofit/retrofit.dart';

part 'batch_remote.g.dart';

@RestApi()
abstract class BatchRemote {
  factory BatchRemote(Dio dio) =>
      _BatchRemote(dio, baseUrl: Environment.baseUrl);

  @GET('batches')
  Future<BaseResponse<PaginatedResponse<BatchModel>>> fectBatchData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
  );

  @POST('batches')
  Future<BaseResponse<BatchModel>> createBatch(
    @Body() BatchRequest batchRequest,
  );

  @DELETE('/batches/{id}')
  Future<BaseResponse> deleteBatch(@Path() int id);

  @PUT('/batches/{id}')
  Future<BaseResponse> updateBatch(
    @Path() int id,
    @Body() BatchRequest batchRequest,
  );
}
