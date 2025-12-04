import 'package:educheck_web/src/domain/entities/subject_entity.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';

class SubjectOffersEntity {
  final int? id;
  final SubjectEntity? subject;
  final ClassEntity? classes;
  final SemesterEntity? semester;
  final TeacherEntity? teacher;
  final String startDate;
  final String endDate;
  final String? createdAt;
  final String? updatedAt;

  SubjectOffersEntity({
    required this.id,
    required this.subject,
    required this.classes,
    required this.semester,
    this.teacher,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.updatedAt,
  });
}
