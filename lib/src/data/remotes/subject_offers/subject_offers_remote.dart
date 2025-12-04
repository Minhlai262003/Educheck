import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/schedule_subject_offer_model.dart';
import 'package:educheck_web/src/data/models/student_subject_offer_model.dart';
import 'package:educheck_web/src/data/models/subject_offers_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:educheck_web/src/data/remotes/subject_offers/requests/subject_offers_request.dart';
import 'package:retrofit/retrofit.dart';

part 'subject_offers_remote.g.dart';

@RestApi()
abstract class SubjectOffersRemote {
  factory SubjectOffersRemote(Dio dio) =>
      _SubjectOffersRemote(dio, baseUrl: Environment.baseUrl);

  @GET('subject-offers')
  Future<BaseResponse<PaginatedResponse<SubjectOffersModel>>>
  fetchSubjectOffersData(
    @Query('per_page') int? perPage,
    @Query('page') int? page,
    @Query('filters[subject_id]') int? subjectId,
    @Query('filters[semester_id]') int? semesterId,
    @Query('filters[classes_id]') int? classesId,
  );

  @POST('subject-offers')
  Future<BaseResponse<SubjectOffersModel>> createSubjectOffer(
    @Body() SubjectOffersRequest subjectOffersRequest,
  );

  @PUT('subject-offers/{id}')
  Future<BaseResponse<SubjectOffersModel>> updateSubjectOffer(
    @Path('id') int id,
    @Body() SubjectOffersRequest subjectOffersRequest,
  );

  @DELETE('subject-offers/{id}')
  Future<BaseResponse<dynamic>> deleteSubjectOffer(@Path('id') int id);

  @GET('subject-offers/{id}/schedules')
  Future<BaseResponse<List<ScheduleSubjectOfferModel>>>
  fetchScheduleSubjectOffersData(@Path() int id);

  @GET('teachers/subject-offers')
  Future<BaseResponse<List<SubjectOffersModel>>> fetchTeacherSubjectOffers();

  @GET('subject-offers/{id}/students')
  Future<BaseResponse<List<StudentSubjectOfferModel>>>
  fetchSubjectOfferStudents(@Path('id') int id);
}
