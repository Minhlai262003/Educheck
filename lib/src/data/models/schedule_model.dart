import 'package:educheck_web/src/data/models/room_model.dart';
import 'package:educheck_web/src/data/models/subject_model.dart';
import 'package:educheck_web/src/data/models/teacher_model.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';

class ScheduleModel {
  final int id;
  final RoomModel room;
  final SubjectModel subject;
  final TeacherModel teacher;
  final String startTime;
  final String endTime;
  final bool isAttendance;
  final String date;
  final String createdAt;
  final String updatedAt;

  ScheduleModel({
    required this.id,
    required this.room,
    required this.subject,
    required this.teacher,
    required this.startTime,
    required this.endTime,
    required this.isAttendance,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'],
      room: RoomModel.fromJson(json['room']),
      subject: SubjectModel.fromJson(json['subject']),
      teacher: TeacherModel.fromJson(json['teacher']),
      startTime: json['start_time'],
      endTime: json['end_time'],
      isAttendance: json['is_attendance'],
      date: json['date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'room': room.toJson(),
      'subject': subject.toJson(),
      'teacher': teacher.toJson(),
      'start_time': startTime,
      'end_time': endTime,
      'is_attendance': isAttendance,
      'date': date,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  ScheduleEntity toEntity() {
    return ScheduleEntity(
      id: id,
      room: room.toEntity(),
      subject: subject.toEntity(),
      teacher: teacher.toEntity(),
      startTime: startTime,
      endTime: endTime,
      isAttendance: isAttendance,
      date: date,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
