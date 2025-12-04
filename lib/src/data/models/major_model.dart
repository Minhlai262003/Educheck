import 'package:educheck_web/src/data/models/department_model.dart';
import 'package:educheck_web/src/domain/entities/major_entity.dart';

class MajorModel {
  final int id;
  final String name;
  final DepartmentModel? department;
  final String createdAt;
  final String updatedAt;

  MajorModel({
    required this.id,
    required this.name,
    required this.department,
    required this.createdAt,
    required this.updatedAt,
  });

  factory MajorModel.fromJson(Map<String, dynamic> json) {
    return MajorModel(
      id: json['id'] as int,
      name: json['name'] as String,
      department: DepartmentModel.fromJson(json['department']),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'department': department?.toJson(),
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  MajorEntity toEntity() {
    return MajorEntity(
      id: id,
      name: name,
      department: department?.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
