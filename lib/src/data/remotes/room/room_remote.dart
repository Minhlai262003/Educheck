import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/env/environment.dart';
import 'package:educheck_web/src/data/models/room_model.dart';
import 'package:educheck_web/src/data/remotes/response/base_response.dart';
import 'package:educheck_web/src/data/remotes/response/paginated_response.dart';
import 'package:retrofit/retrofit.dart';

part 'room_remote.g.dart';

@RestApi()
abstract class RoomRemote {
  factory RoomRemote(Dio dio) => _RoomRemote(dio, baseUrl: Environment.baseUrl);
  @GET('rooms')
  Future<BaseResponse<PaginatedResponse<RoomModel>>> fetchRoomData();
}
