import 'room_entity.dart';
import 'subject_entity.dart';
import 'teacher_entity.dart';

class ScheduleEntity {
  final int id;
  final RoomEntity room;
  final SubjectEntity subject;
  final TeacherEntity teacher;
  final String startTime;
  final String endTime;
  final bool isAttendance;
  final String date;
  final String createdAt;
  final String updatedAt;

  ScheduleEntity({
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
}
