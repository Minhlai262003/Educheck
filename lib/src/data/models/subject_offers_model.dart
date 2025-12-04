import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/data/models/subject_model.dart';
import 'package:educheck_web/src/data/models/class_model.dart';
import 'package:educheck_web/src/data/models/semester_model.dart';
import 'package:educheck_web/src/data/models/teacher_model.dart';

class SubjectOffersModel {
  final int? id;
  final SubjectModel subject;
  final ClassModel classes;
  final SemesterModel semester;
  final TeacherModel? teacher;
  final String startDate;
  final String endDate;
  final String? createdAt;
  final String? updatedAt;

  SubjectOffersModel({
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

  factory SubjectOffersModel.fromJson(Map<String, dynamic> json) {
    return SubjectOffersModel(
      id: json['id'],
      subject: SubjectModel.fromJson(json['subject']),
      classes: ClassModel.fromJson(json['classes']),
      semester: SemesterModel.fromJson(json['semester']),
      teacher: json['teacher'] != null ? TeacherModel.fromJson(json['teacher']) : null,
      startDate: json['start_date'],
      endDate: json['end_date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subject.toJson(),
      'classes': classes.toJson(),
      'semester': semester.toJson(),
      'teacher': teacher!.toJson(),
      'start_date': startDate,
      'end_date': endDate,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  SubjectOffersEntity toEntity() {
    return SubjectOffersEntity(
      id: id ?? 0,
      subject: subject.toEntity(),
      classes: classes.toEntity(),
      semester: semester.toEntity(),
      teacher: teacher?.toEntity(),
      startDate: startDate,
      endDate: endDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}