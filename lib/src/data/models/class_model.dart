import 'package:educheck_web/src/data/models/major_model.dart';
import 'package:educheck_web/src/data/models/batch_model.dart';
import 'package:educheck_web/src/domain/entities/class_entity.dart';

class ClassModel {
  final int id;
  final String name;
  final MajorModel major;
  final BatchModel batch;
  final String createdAt;
  final String updatedAt;

  ClassModel({
    required this.id,
    required this.name,
    required this.major,
    required this.batch,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'] as int,
      name: json['name'] as String,
      major: MajorModel.fromJson(json['major'] as Map<String, dynamic>),
      batch: BatchModel.fromJson(json['batch'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  ClassEntity toEntity() {
    return ClassEntity(
      id: id,
      name: name,
      major: major.toEntity(),
      batch: batch.toEntity(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'major': major.toJson(),
      'batch': batch.toJson(),
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}