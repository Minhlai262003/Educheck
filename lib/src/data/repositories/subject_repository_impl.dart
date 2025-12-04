import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/subject/requests/subjects_request.dart';
import 'package:educheck_web/src/data/remotes/subject/subject_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_repository.dart';

class SubjectRepositoryImpl implements SubjectRepository {
  final SubjectRemote _subjectRemote;
  SubjectRepositoryImpl(this._subjectRemote);
  @override
  Future<BaseEntity<PaginatedEntity<SubjectEntity>>> fetchSubjectData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final listSubjectResponse = await _subjectRemote.fetchSubjectData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['major_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<SubjectEntity>>(
        PaginatedEntity(
          data:
              listSubjectResponse.data!.data
                  .map((subject) => subject.toEntity())
                  .toList(),
          currentPage: listSubjectResponse.data!.currentPage,
          lastPage: listSubjectResponse.data!.lastPage,
          perPage: listSubjectResponse.data!.perPage,
          total: listSubjectResponse.data!.total,
        ),
        listSubjectResponse.success,

        listSubjectResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<SubjectEntity>> createSubject(
    String nameSubject,
    int credit,
    int idMajor,
  ) async {
    try {
      final createSubjectResponse = await _subjectRemote.createSubject(
        SubjectRequest(name: nameSubject, credit: credit, majorId: idMajor),
      );
      return BaseEntity<SubjectEntity>(
        createSubjectResponse.data?.toEntity(),
        createSubjectResponse.success,
        createSubjectResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> updateSubject(
    int idSubject,
    String nameSubject,
    int credit,
    int idMajor,
  ) async {
    try {
      final updateSubjectResponse = await _subjectRemote.updateSubject(
        idSubject,
        SubjectRequest(name: nameSubject, credit: credit, majorId: idMajor),
      );
      return BaseEntity(
        null,
        updateSubjectResponse.success,
        updateSubjectResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteSubject(int id) async {
    try {
      final deleteSubjectResponse = await _subjectRemote.deleteSubject(id);
      return BaseEntity(
        null,
        deleteSubjectResponse.success,
        deleteSubjectResponse.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}
