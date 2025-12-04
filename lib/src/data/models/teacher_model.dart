import 'package:educheck_web/src/data/models/department_model.dart';
import 'package:educheck_web/src/domain/entities/teacher_entity.dart';

class TeacherModel {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? email;
  final int? gender;
  final String? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final DepartmentModel? department;
  final String? startWorkingDate;
  final String? createdAt;
  final String? updatedAt;

  TeacherModel({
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

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      fullName: json['full_name'],
      email: json['email'],
      gender: json['gender'] as int?,
      dateOfBirth: json['date_of_birth'] as String?,
      address: json['address'] as String?,
      phoneNumber: json['phone_number'] as String?,
      department:
          json['department'] != null
              ? DepartmentModel.fromJson(json['department'])
              : null,
      startWorkingDate: json['start_working_date'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'first_name': firstName,
    'last_name': lastName,
    'full_name': fullName,
    'email': email,
    'gender': gender,
    'date_of_birth': dateOfBirth,
    'address': address,
    'phone_number': phoneNumber,
    'department': department?.toJson(),
    'start_working_date': startWorkingDate,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };

  TeacherEntity toEntity() {
    return TeacherEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: email,
      gender: gender,
      dateOfBirth: dateOfBirth,
      address: address,
      phoneNumber: phoneNumber,
      department: department?.toEntity(),
      startWorkingDate: startWorkingDate,
    );
  }
}
