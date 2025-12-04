import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';

abstract class RoomRepository {
  Future<BaseEntity<PaginatedEntity>> fetchRoomData();
}
