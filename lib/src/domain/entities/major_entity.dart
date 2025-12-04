import 'package:educheck_web/src/domain/entities/department_entity.dart';

class MajorEntity {
  final int? id;
  final String? name;
  final DepartmentEntity? department;
  final String? createdAt;
  final String? updatedAt;

  MajorEntity({
    required this.id,
    required this.name,
    this.department,
    required this.createdAt,
    required this.updatedAt,
  });
}
