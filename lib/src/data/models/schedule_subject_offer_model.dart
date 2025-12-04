import 'package:educheck_web/src/data/models/room_model.dart';
import 'package:educheck_web/src/domain/entities/schedule_subject_offer_entity.dart';

class ScheduleSubjectOfferModel {
  int? id;
  RoomModel? room;
  String? startTime;
  String? endTime;
  String? date;
  String? createdAt;
  String? updatedAt;

  ScheduleSubjectOfferModel({
    this.id,
    this.room,
    this.startTime,
    this.endTime,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  factory ScheduleSubjectOfferModel.fromJson(Map<String, dynamic> json) {
    return ScheduleSubjectOfferModel(
      id: json['id'],
      room: json['room'] != null ? RoomModel.fromJson(json['room']) : null,
      startTime: json['start_time'],
      endTime: json['end_time'],
      date: json['date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'room': room?.toJson(),
      'start_time': startTime,
      'end_time': endTime,
      'date': date,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  ScheduleSubjectOfferEntity toEntity() {
    return ScheduleSubjectOfferEntity(
      id: id,
      room: room?.toEntity(),
      date: date,
      startTime: startTime,
      endTime: endTime,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
