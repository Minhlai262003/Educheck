import 'package:educheck_web/src/domain/entities/class_entity.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';

class StudentEntity {
  final int? id;
  final String firstName;
  final String lastName;
  final String fullName;
  final String email;
  final int gender;
  final String dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final String enrollmentDate;
  final String graduationDate;
  final int? status;
  final MajorEntity? major;
  final ClassEntity? classroom;
  final String? createdAt;
  final String? updatedAt;

  StudentEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.fullName,
    required this.email,
    required this.gender,
    required this.dateOfBirth,
    required this.address,
    required this.phoneNumber,
    required this.enrollmentDate,
    required this.graduationDate,
    required this.status,
    required this.major,
    required this.classroom,
    required this.createdAt,
    required this.updatedAt,
  });
}
