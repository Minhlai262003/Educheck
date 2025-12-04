import 'package:educheck_web/src/data/models/class_model.dart';
import 'package:educheck_web/src/data/models/major_model.dart';
import 'package:educheck_web/src/data/models/score_model.dart';
import 'package:educheck_web/src/domain/entities/student_subject_offer_entity.dart';

class StudentSubjectOfferModel {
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
  final MajorModel? major;
  final ClassModel? classroom;
  ScoreModel? score;
  final String? createdAt;
  final String? updatedAt;

  StudentSubjectOfferModel({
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

  factory StudentSubjectOfferModel.fromJson(Map<String, dynamic> json) {
    return StudentSubjectOfferModel(
      id: json['id'] as int?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      fullName: json['full_name'] as String?,
      email: json['email'] as String?,
      gender: json['gender'] as int?,
      dateOfBirth: json['date_of_birth'] as String?,
      address: json['address'] as String?,
      phoneNumber: json['phone_number'] as String?,
      enrollmentDate: json['enrollment_date'] as String?,
      graduationDate: json['graduation_date'] as String?,
      status: json['status'] as int?,
      major: json['major'] != null ? MajorModel.fromJson(json['major']) : null,
      classroom:
          json['classroom'] != null
              ? ClassModel.fromJson(json['classroom'])
              : null,
      score: json['score'] != null ? ScoreModel.fromJson(json['score']) : null,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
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
      'score': score?.toJson(),
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  StudentSubjectOfferEntity toEntity() {
    return StudentSubjectOfferEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: email,
      gender: gender,
      dateOfBirth: dateOfBirth,
      address: address,
      phoneNumber: phoneNumber,
      score: score?.toEntity(),
    );
  }
}
