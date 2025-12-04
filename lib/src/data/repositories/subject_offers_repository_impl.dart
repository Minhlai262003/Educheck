import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/subject_offers/subject_offers_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/student_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';
import 'package:educheck_web/src/data/remotes/subject_offers/requests/subject_offers_request.dart';

class SubjectOffersRepositoryImpl implements SubjectOffersRepository {
  final SubjectOffersRemote _subjectOffersRemote;
  SubjectOffersRepositoryImpl(this._subjectOffersRemote);

  @override
  Future<BaseEntity<PaginatedEntity<SubjectOffersEntity>>>
  fetchSubjectOffersData(SearchParamsEntity searchParams) async {
    try {
      final response = await _subjectOffersRemote.fetchSubjectOffersData(
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['subject_id'] as int?,
        searchParams.filters?['semester_id'] as int?,
        searchParams.filters?['classes_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<SubjectOffersEntity>>(
        PaginatedEntity(
          data: response.data!.data.map((offer) => offer.toEntity()).toList(),
          currentPage: response.data!.currentPage,
          lastPage: response.data!.lastPage,
          perPage: response.data!.perPage,
          total: response.data!.total,
        ),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<SubjectOffersEntity>> createSubjectOffer(
    SubjectOffersEntity entity,
  ) async {
    try {
      final response = await _subjectOffersRemote.createSubjectOffer(
        SubjectOffersRequest(
          subjectId: entity.subject!.id!,
          classesId: entity.classes!.id!,
          semesterId: entity.semester!.id!,
          teacherId: entity.teacher!.id!,
          startDate: entity.startDate,
          endDate: entity.endDate,
        ),
      );
      return BaseEntity<SubjectOffersEntity>(
        response.data?.toEntity(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteSubjectOffer(int id) async {
    try {
      final response = await _subjectOffersRemote.deleteSubjectOffer(id);
      return BaseEntity(response.data, response.success, response.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<SubjectOffersEntity>> updateSubjectOffer(
    SubjectOffersEntity entity,
  ) async {
    try {
      final response = await _subjectOffersRemote.updateSubjectOffer(
        entity.id!,
        SubjectOffersRequest(
          subjectId: entity.subject!.id!,
          classesId: entity.classes!.id!,
          semesterId: entity.semester!.id!,
          teacherId: entity.teacher!.id!,
          startDate: entity.startDate,
          endDate: entity.endDate,
        ),
      );
      return BaseEntity<SubjectOffersEntity>(
        response.data?.toEntity(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<List<ScheduleSubjectOfferEntity>>>
  fetchScheduleSubjectOffersData(int id) async {
    try {
      final listScheduleResponse = await _subjectOffersRemote
          .fetchScheduleSubjectOffersData(id);
      return BaseEntity<List<ScheduleSubjectOfferEntity>>(
        listScheduleResponse.data!
            .map((schedule) => schedule.toEntity())
            .toList(),
        listScheduleResponse.success,
        listScheduleResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<List<SubjectOffersEntity>>>
  fetchTeacherSubjectOffers() async {
    try {
      final response = await _subjectOffersRemote.fetchTeacherSubjectOffers();
      return BaseEntity<List<SubjectOffersEntity>>(
        response.data!.map((offer) => offer.toEntity()).toList(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<List<StudentSubjectOfferEntity>>> fetchSubjectOfferStudents(
    int id,
  ) async {
    try {
      final response = await _subjectOffersRemote.fetchSubjectOfferStudents(id);
      return BaseEntity<List<StudentSubjectOfferEntity>>(
        response.data!.map((student) => student.toEntity()).toList(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message =
            data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(null, success, message);
      } else {
        print("Unexpected error: $e");
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}
