import 'package:dio/dio.dart';
import 'package:educheck_web/src/data/remotes/room/room_remote.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/room_entity.dart';
import 'package:educheck_web/src/domain/repositories/room_repository.dart';

class RoomRepositoryImpl implements RoomRepository {
  final RoomRemote _roomRemote;
  RoomRepositoryImpl(this._roomRemote);
  @override
  Future<BaseEntity<PaginatedEntity>> fetchRoomData() async {
    try {
      final listRoomResponse = await _roomRemote.fetchRoomData();
      return BaseEntity<PaginatedEntity<RoomEntity>>(
        PaginatedEntity(
          data:
              listRoomResponse.data!.data
                  .map((major) => major.toEntity())
                  .toList(),
          currentPage: listRoomResponse.data!.currentPage,
          lastPage: listRoomResponse.data!.lastPage,
          perPage: listRoomResponse.data!.perPage,
          total: listRoomResponse.data!.total,
        ),
        listRoomResponse.success,
        listRoomResponse.message,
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
