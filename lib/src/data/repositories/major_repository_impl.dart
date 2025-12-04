import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/major/major_remote.dart';
import 'package:educheck_web/src/data/remotes/major/requests/major_request.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/major_repository.dart';

class MajorRepositoryImpl implements MajorRepository {
  final MajorRemote _majorRemote;
  MajorRepositoryImpl(this._majorRemote);
  @override
  Future<BaseEntity<PaginatedEntity<MajorEntity>>> fetchMajorData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final listMajorsResponse = await _majorRemote.fetchMajorData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['department_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<MajorEntity>>(
        PaginatedEntity(
          data:
              listMajorsResponse.data!.data
                  .map((major) => major.toEntity())
                  .toList(),
          currentPage: listMajorsResponse.data!.currentPage,
          lastPage: listMajorsResponse.data!.lastPage,
          perPage: listMajorsResponse.data!.perPage,
          total: listMajorsResponse.data!.total,
        ),
        listMajorsResponse.success,
        listMajorsResponse.message,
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
  Future<BaseEntity<MajorEntity>> createMajor(
    String nameMajor,
    int idDepartment,
  ) async {
    try {
      final createMajorResponse = await _majorRemote.createMajor(
        MajorRequest(name: nameMajor, departmentId: idDepartment),
      );
      return BaseEntity(
        createMajorResponse.data?.toEntity(),
        createMajorResponse.success,
        createMajorResponse.message,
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
  Future<BaseEntity> deleteMajor(int id) async {
    try {
      final deleteMajorResponse = await _majorRemote.deleteMajor(id);
      return BaseEntity(
        null,
        deleteMajorResponse.success,
        deleteMajorResponse.message,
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
  Future<BaseEntity> updateMajor(
    int idMajor,
    String nameMajor,
    int idDepartment,
  ) async {
    try {
      final updateMajorResponse = await _majorRemote.updateMajor(
        idMajor,
        MajorRequest(name: nameMajor, departmentId: idDepartment),
      );
      return BaseEntity(
        null,
        updateMajorResponse.success,
        updateMajorResponse.message,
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
