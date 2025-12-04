import 'package:educheck_web/src/data/models/major_model.dart';
import 'package:educheck_web/src/domain/entities/subject_entity.dart';

class SubjectModel {
  final int id;
  final String name;
  final int credit;
  final MajorModel major;
  final String createdAt;
  final String updatedAt;

  SubjectModel({
    required this.id,
    required this.name,
    required this.credit,
    required this.major,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json['id'],
      name: json['name'],
      credit: json['credit'],
      major: MajorModel.fromJson(json['major']),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'credit': credit,
      'major': major.toJson(),
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  SubjectEntity toEntity() {
    return SubjectEntity(
      id: id,
      name: name,
      credit: credit,
      major: major.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
