import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/department_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:retrofit/retrofit.dart';

part 'department_remote.g.dart';

@RestApi()
abstract class DepartmentRemote {
  factory DepartmentRemote(Dio dio) =>
      _DepartmentRemote(dio, baseUrl: Environment.baseUrl);

  @GET('departments')
  Future<BaseResponse<PaginatedResponse<DepartmentModel>>> fetchDepartmentData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
  );

  @POST('departments')
  Future<BaseResponse<DepartmentModel>> createDepartment(
    @Body() Map<String, dynamic> body,
  );

  @PUT('departments/{id}')
  Future<BaseResponse<DepartmentModel>> updateDepartment(
    @Path('id') int id,
    @Body() Map<String, dynamic> body,
  );

  @DELETE('departments/{id}')
  Future<BaseResponse<dynamic>> deleteDepartment(@Path('id') int id);
}
