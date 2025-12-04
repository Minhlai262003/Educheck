import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/semester/semester_remote.dart';
import 'package:educheck_web/src/data/remotes/semester/requests/semester_request.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/repositories/semester_repository.dart';

class SemesterRepositoryImpl implements SemesterRepository {
  final SemesterRemote _semesterRemote;
  SemesterRepositoryImpl(this._semesterRemote);

  @override
  Future<BaseEntity<PaginatedEntity<SemesterEntity>>> fetchSemesterData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final response = await _semesterRemote.fetchSemesterData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['batch_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<SemesterEntity>>(
        PaginatedEntity(
          data:
              response.data!.data
                  .map((semester) => semester.toEntity())
                  .toList(),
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
  Future<BaseEntity<SemesterEntity>> createSemester(
    String nameSemester,
    int idBatch,
    String startDate,
    String endDate,
  ) async {
    try {
      final response = await _semesterRemote.createSemester(
        SemesterRequest(
          name: nameSemester,
          batchId: idBatch,
          startDate: startDate,
          endDate: endDate,
        ),
      );
      return BaseEntity(
        response.data?.toEntity(),
        response.success,
        response.message,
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
  Future<BaseEntity> deleteSemester(int id) async {
    try {
      final deleteSemesterResponse = await _semesterRemote.deleteSemester(id);
      return BaseEntity(
        null,
        deleteSemesterResponse.success,
        deleteSemesterResponse.message,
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
        // Optional: return a default error response or throw
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> updateSemester(
    int idsemester,
    String nameSemester,
    int idBatch,
    String startDate,
    String endDate,
  ) async {
    try {
      final updatesemesterResponse = await _semesterRemote.updateSemester(
        idsemester,
        SemesterRequest(
          name: nameSemester,
          batchId: idBatch,
          startDate: startDate,
          endDate: endDate,
        ),
      );
      return BaseEntity(
        null,
        updatesemesterResponse.success,
        updatesemesterResponse.message,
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
        // Optional: return a default error response or throw
        return BaseEntity(null, false, 'Unexpected error: $e');
      }
    }
  }
}
