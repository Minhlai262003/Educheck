import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/score_entity.dart';

class StudentSubjectOfferEntity {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? email;
  final int? gender;
  final String? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final String? enrollmentDate;
  final String? graduationDate;
  final int? status;
  final MajorEntity? major;
  final ClassEntity? classroom;
  ScoreEntity? score;
  final String? createdAt;
  final String? updatedAt;

  StudentSubjectOfferEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.address,
    this.phoneNumber,
    this.enrollmentDate,
    this.graduationDate,
    this.status,
    this.major,
    this.classroom,
    this.score,
    this.createdAt,
    this.updatedAt,
  });
}
