import 'package:educheck_web/src/data/models/class_model.dart';
import 'package:educheck_web/src/data/models/major_model.dart';
import 'package:educheck_web/src/domain/entities/student_entity.dart';

class StudentModel {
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
  final MajorModel? major;
  final ClassModel? classroom;
  final String? createdAt;
  final String? updatedAt;

  StudentModel({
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

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      fullName: json['full_name'],
      email: json['email'],
      gender: json['gender'],
      dateOfBirth: json['date_of_birth'],
      address: json['address'] as String?,
      phoneNumber: json['phone_number'] as String?,
      enrollmentDate: json['enrollment_date'],
      graduationDate: json['graduation_date'],
      status: json['status'],
      major: json['major'] != null ? MajorModel.fromJson(json['major']) : null,
      classroom:
          json['classroom'] != null
              ? ClassModel.fromJson(json['classroom'])
              : null,
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'full_name': fullName,
      'email': email,
      'gender': gender,
      'date_of_birth': dateOfBirth,
      'address': address,
      'phone_number': phoneNumber,
      'enrollment_date': enrollmentDate,
      'graduation_date': graduationDate,
      'status': status,
      'major': major?.toJson(),
      'classroom': classroom?.toJson(),
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  StudentEntity toEntity() {
    return StudentEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: email,
      gender: gender,
      dateOfBirth: dateOfBirth,
      address: address,
      phoneNumber: phoneNumber,
      enrollmentDate: enrollmentDate,
      graduationDate: graduationDate,
      status: status,
      major: major?.toEntity(),
      classroom: classroom?.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
