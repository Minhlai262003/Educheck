import 'package:educheck_web/src/domain/entities/major_entity.dart';

class SubjectEntity {
  final int? id;
  final String? name;
  final int? credit;
  final MajorEntity? major;
  final String? createdAt;
  final String? updatedAt;

  SubjectEntity({
    required this.id,
    required this.name,
    required this.credit,
    required this.major,
    required this.createdAt,
    required this.updatedAt,
  });
}
