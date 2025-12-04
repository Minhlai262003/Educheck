import 'package:educheck_web/src/domain/entities/department_entity.dart';

class TeacherEntity {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? email;
  final int? gender;
  final String? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final DepartmentEntity? department;
  final String? startWorkingDate;
  final String? createdAt;
  final String? updatedAt;

  TeacherEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.address,
    this.phoneNumber,
    this.department,
    this.startWorkingDate,
    this.createdAt,
    this.updatedAt,
  });
}
