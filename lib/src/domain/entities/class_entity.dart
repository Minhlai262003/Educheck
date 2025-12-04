import 'package:educheck_web/src/domain/entities/major_entity.dart';
import 'package:educheck_web/src/domain/entities/batch_entity.dart';

class ClassEntity {
  final int? id;
  final String? name;
  final MajorEntity? major;
  final BatchEntity? batch;
  final String? createdAt;
  final String? updatedAt;

  ClassEntity({
    required this.id,
    required this.name,
    required this.major,
    required this.batch,
    required this.createdAt,
    required this.updatedAt,
  });
}
