import 'package:educheck_web/src/domain/entities/user_entity.dart';

class UserModel {
  final int id;
  final String? firstName;
  final String? lastName;
  final String fullName;
  final String email;
  final int? gender;
  final String? dateOfBirth;
  final String? phoneNumber;
  final String? address;
  final int role;
  final String? createdAt;
  final String updatedAt;

  UserModel({
    required this.id,
    this.firstName,
    this.lastName,
    required this.fullName,
    required this.email,
    this.gender,
    this.dateOfBirth,
    this.phoneNumber,
    this.address,
    required this.role,
    this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      gender: json['gender'] as int?,
      dateOfBirth: json['date_of_birth'] as String?,
      phoneNumber: json['phone_number'] as String?,
      address: json['address'] as String?,
      role: json['role'] as int,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String,
    );
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: email,
      gender: gender,
      dateOfBirth: dateOfBirth,
      phoneNumber: phoneNumber,
      address: address,
      role: role,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}