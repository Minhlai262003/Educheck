import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';

class StudentScheduleModel {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? fullName;
  final String? email;
  final int? gender;
  final DateTime? dateOfBirth;
  final String? address;
  final String? phoneNumber;
  final int? status;
  final bool? hasAttended;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  StudentScheduleModel({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.address,
    this.phoneNumber,
    this.status,
    this.hasAttended,
    this.createdAt,
    this.updatedAt,
  });

  factory StudentScheduleModel.fromJson(Map<String, dynamic> json) =>
      StudentScheduleModel(
        id: json['id'] as int?,
        firstName: json['first_name'] as String?,
        lastName: json['last_name'] as String?,
        fullName: json['full_name'] as String?,
        email: json['email'] as String?,
        gender: json['gender'] as int?,
        dateOfBirth:
            json['date_of_birth'] != null
                ? DateTime.tryParse(json['date_of_birth'])
                : null,
        address: json['address'] as String?,
        phoneNumber: json['phone_number'] as String?,
        status: json['status'] as int?,
        hasAttended: json['has_attended'] as bool?,
        createdAt:
            json['created_at'] != null
                ? DateTime.tryParse(json['created_at'])
                : null,
        updatedAt:
            json['updated_at'] != null
                ? DateTime.tryParse(json['updated_at'])
                : null,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'first_name': firstName,
    'last_name': lastName,
    'full_name': fullName,
    'email': email,
    'gender': gender,
    'date_of_birth': dateOfBirth?.toIso8601String(),
    'address': address,
    'phone_number': phoneNumber,
    'status': status,
    'has_attended': hasAttended,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };

  StudentScheduleEntity toEntity() {
    return StudentScheduleEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: email,
      address: address,
      phoneNumber: phoneNumber,
      gender: gender,
      dateOfBirth: dateOfBirth,
      status: status,
      hasAttended: hasAttended,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
