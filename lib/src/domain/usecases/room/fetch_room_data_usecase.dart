import 'package:educheck_web/src/domain/repositories/room_repository.dart';

class FetchRoomDataUsecase {
  final RoomRepository _roomRepository;
  FetchRoomDataUsecase(this._roomRepository);
  Future execute() {
    return _roomRepository.fetchRoomData();
  }
}
