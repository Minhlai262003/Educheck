import 'package:educheck_web/src/domain/entities/score_entity.dart';

class ScoreModel {
  final double? attendance;
  final double? checkpoint;
  final double? finalExam;

  ScoreModel({this.attendance, this.checkpoint, this.finalExam});

  factory ScoreModel.fromJson(Map<String, dynamic> json) {
    return ScoreModel(
      attendance: (json['attendance'] as num?)?.toDouble(),
      checkpoint: (json['checkpoint'] as num?)?.toDouble(),
      finalExam: (json['final_exam'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'attendance': attendance,
      'checkpoint': checkpoint,
      'final_exam': finalExam,
    };
  }

  ScoreEntity toEntity() {
    return ScoreEntity(
      attendance: attendance,
      checkpoint: checkpoint,
      finalExam: finalExam,
    );
  }
}
