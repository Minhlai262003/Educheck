import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/subject_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:educheck_web/src/data/remotes/subject/requests/subjects_request.dart';
import 'package:retrofit/retrofit.dart';

part 'subject_remote.g.dart';

@RestApi()
abstract class SubjectRemote {
  factory SubjectRemote(Dio dio) =>
      _SubjectRemote(dio, baseUrl: Environment.baseUrl);

  @GET('subjects')
  Future<BaseResponse<PaginatedResponse<SubjectModel>>> fetchSubjectData(
    @Query('query') String? query,
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[major_id]') int? majorId,
  );
  @POST('subjects')
  Future<BaseResponse<SubjectModel>> createSubject(
    @Body() SubjectRequest subjectRequest,
  );
  @PUT('subjects/{id}')
  Future<BaseResponse> updateSubject(
    @Path() int id,
    @Body() SubjectRequest subjectRequest,
  );
  @DELETE('subjects/{id}')
  Future<BaseResponse> deleteSubject(@Path() int id);
}
