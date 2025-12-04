import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/search_params_entity.dart';

abstract class BatchRepository {
  Future<BaseEntity<PaginatedEntity<BatchEntity>>> fetchData(
    SearchParamsEntity seachParam,
  );
  Future<BaseEntity<BatchEntity>> createBatch(String name);
  Future<BaseEntity> deleteBatch(int id);
  Future<BaseEntity> updateBatch(int id, String name);
}
