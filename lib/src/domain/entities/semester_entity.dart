import 'package:educheck_web/src/domain/entities/batch_entity.dart';

class SemesterEntity {
  final int? id;
  final String? name;
  final String? startDate;
  final String? endDate;
  final BatchEntity? batch;
  final String? createdAt;
  final String? updatedAt;

  SemesterEntity({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.batch,
    required this.createdAt,
    required this.updatedAt,
  });
}
