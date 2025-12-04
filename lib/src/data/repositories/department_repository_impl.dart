import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/department/department_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/department_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/department_repository.dart';

class DepartmentRepositoryImpl implements DepartmentRepository {
  final DepartmentRemote _departmentRemote;
  DepartmentRepositoryImpl(this._departmentRemote);
  @override
  Future<BaseEntity<PaginatedEntity<DepartmentEntity>>> fetchDepartmentData(
    SearchParamsEntity searchParams,
  ) async {
    try {
      final listDepartmentResponse = await _departmentRemote
          .fetchDepartmentData(
            searchParams.query,
            searchParams.perPage,
            searchParams.page,
          );
      return BaseEntity<PaginatedEntity<DepartmentEntity>>(
        PaginatedEntity(
          data:
              listDepartmentResponse.data!.data
                  .map((department) => department.toEntity())
                  .toList(),
          currentPage: listDepartmentResponse.data!.currentPage,
          lastPage: listDepartmentResponse.data!.lastPage,
          perPage: listDepartmentResponse.data!.perPage,
          total: listDepartmentResponse.data!.total,
        ),
        listDepartmentResponse.success,
        listDepartmentResponse.message,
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
  Future<BaseEntity<DepartmentEntity>> createDepartment(String name) async {
    try {
      final response = await _departmentRemote.createDepartment({'name': name});
      return BaseEntity<DepartmentEntity>(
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
        return BaseEntity<DepartmentEntity>(
          null,
          false,
          'Unexpected error: $e',
        );
      }
    }
  }

  @override
  Future<BaseEntity> deleteDepartment(int id) async {
    try {
      final response = await _departmentRemote.deleteDepartment(id);
      return BaseEntity(null, response.success, response.message);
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
  Future<BaseEntity<DepartmentEntity>> updateDepartment(
    int id,
    String name,
  ) async {
    try {
      final response = await _departmentRemote.updateDepartment(id, {
        'name': name,
      });
      return BaseEntity<DepartmentEntity>(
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
        return BaseEntity<DepartmentEntity>(
          null,
          false,
          'Unexpected error: $e',
        );
      }
    }
  }
}
