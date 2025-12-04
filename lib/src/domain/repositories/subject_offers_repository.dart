import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/student_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';

abstract class SubjectOffersRepository {
  Future<BaseEntity<PaginatedEntity<SubjectOffersEntity>>>
  fetchSubjectOffersData(SearchParamsEntity searchParams);
  Future<BaseEntity<SubjectOffersEntity>> createSubjectOffer(
    SubjectOffersEntity subjectOffersEntity,
  );
  Future<BaseEntity> deleteSubjectOffer(int id);
  Future<BaseEntity<SubjectOffersEntity>> updateSubjectOffer(
    SubjectOffersEntity subjectOffersEntity,
  );
  Future<BaseEntity<List<ScheduleSubjectOfferEntity>>>
  fetchScheduleSubjectOffersData(int id);

  Future<BaseEntity<List<SubjectOffersEntity>>> fetchTeacherSubjectOffers();

  Future<BaseEntity<List<StudentSubjectOfferEntity>>> fetchSubjectOfferStudents(
    int id,
  );
}
