import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/batch/batch_remote.dart';
import 'package:educheck_web/src/data/remotes/batch/requests/batch_request.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/batch_repository.dart';

class BatchRepositoryImpl implements BatchRepository {
  final BatchRemote _batchRemote;
  BatchRepositoryImpl(this._batchRemote);
  @override
  Future<BaseEntity<PaginatedEntity<BatchEntity>>> fetchData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final batchResponse = await _batchRemote.fectBatchData(
        searchParams.query,
        searchParams.perPage,
        searchParams.page,
      );
      final batchEntity = BaseEntity<PaginatedEntity<BatchEntity>>(
        batchResponse.data != null
            ? PaginatedEntity<BatchEntity>(
              data:
                  batchResponse.data!.data
                      .map((batch) => batch.toEntity())
                      .toList(),
              currentPage: batchResponse.data!.currentPage,
              lastPage: batchResponse.data!.lastPage,
              perPage: batchResponse.data!.perPage,
              total: batchResponse.data!.total,
            )
            : null,
        batchResponse.success,
        batchResponse.message,
      );

      return batchEntity;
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
  Future<BaseEntity<BatchEntity>> createBatch(String name) async {
    try {
      final createBatchResponse = await _batchRemote.createBatch(
        BatchRequest(name: name),
      );

      final batchEntity = BaseEntity<BatchEntity>(
        createBatchResponse.data?.toEntity(),
        createBatchResponse.success,
        createBatchResponse.message,
      );
      return batchEntity;
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity<BatchEntity>(
          null,
          success,
          message,
        );
      } else {
        // Optional: return a default error response or throw
        return BaseEntity<BatchEntity>(null, false, 'Unexpected error: $e');
      }
    }
  }

  @override
  Future<BaseEntity> deleteBatch(int id) async {
    try {
      final response = await _batchRemote.deleteBatch(id);
      return BaseEntity(null, response.success, response.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity<BatchEntity>(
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
  Future<BaseEntity> updateBatch(int id, String name) async {
    try {
      final response = await _batchRemote.updateBatch(
        id,
        BatchRequest(name: name),
      );
      return BaseEntity(null, response.success, response.message);
    } catch (e) {
      if (e is DioException) {
        final data = e.response?.data;
        final success = data is Map ? data['success'] ?? false : false;
        final message = data is Map ? data['message'] ?? 'Unknown error' : 'Unknown error';
        return BaseEntity<BatchEntity>(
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
