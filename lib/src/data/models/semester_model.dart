import 'package:educheck_web/src/domain/entities/semester_entity.dart';
import 'package:educheck_web/src/data/models/batch_model.dart';

class SemesterModel{
    final int? id;
    final String name;
    final String startDate;
    final String endDate;
    final BatchModel? batch;
    final String? createdAt;
    final String? updatedAt;

  SemesterModel({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.batch,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SemesterModel.fromJson(Map<String, dynamic> json) {
    return SemesterModel(
      id: json['id'],
      name: json['name'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      batch: BatchModel.fromJson(json['batch']),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'start_date': startDate,
      'end_date': endDate,
      'batch': batch!.toJson(),
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  SemesterEntity toEntity() {
    return SemesterEntity(
      id: id,
      name: name,
      startDate: startDate,
      endDate: endDate,
      batch: batch!.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
