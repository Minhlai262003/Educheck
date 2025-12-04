import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/class/class_remote.dart';
import 'package:educheck_web/src/data/remotes/class/requests/class_request.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/class_repository.dart';

class ClassRepositoryImpl implements ClassRepository {
  final ClassRemote _classRemote;

  ClassRepositoryImpl(this._classRemote);

  @override
  Future<BaseEntity<PaginatedEntity<ClassEntity>>> fetchClassData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final response = await _classRemote.fetchClassData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
        searchParams.filters?['major_id'] as int?,
        searchParams.filters?['batch_id'] as int?,
      );
      return BaseEntity<PaginatedEntity<ClassEntity>>(
        PaginatedEntity(
          data: response.data!.data.map((c) => c.toEntity()).toList(),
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
  Future<BaseEntity<ClassEntity>> createClass(
    String name,
    int majorId,
    int batchId,
  ) async {
    try {
      final response = await _classRemote.createClass(
        ClassRequest(name: name, majorId: majorId, batchId: batchId),
      );
      return BaseEntity<ClassEntity>(
        response.data?.toEntity(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity<ClassEntity>(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity<ClassEntity>(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity<ClassEntity>> updateClass(
    int id,
    String name,
    int majorId,
    int batchId,
  ) async {
    try {
      final response = await _classRemote.updateClass(
        id,
        ClassRequest(name: name, majorId: majorId, batchId: batchId),
      );
      return BaseEntity<ClassEntity>(
        response.data?.toEntity(),
        response.success,
        response.message,
      );
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity<ClassEntity>(
          null,
          success,
          message,
        );
      } else {
        return BaseEntity<ClassEntity>(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteClass(int id) async {
    try {
      final response = await _classRemote.deleteClass(id);
      return BaseEntity(null, response.success, response.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity<ClassEntity>(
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
