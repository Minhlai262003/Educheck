import 'package:educheck_web/src/domain/entities/room_entity.dart';

class ScheduleSubjectOfferEntity {
  int? id;
  RoomEntity? room;
  String? startTime;
  String? endTime;
  String? date;
  String? createdAt;
  String? updatedAt;

  ScheduleSubjectOfferEntity({
    this.id,
    this.room,
    this.startTime,
    this.endTime,
    this.date,
    this.createdAt,
    this.updatedAt,
  });
}
