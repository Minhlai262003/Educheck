class GradeRequest {
  final double? attendance;
  final double? checkpoint;
  final double? finalExam;

  GradeRequest({
    this.attendance,
    this.checkpoint,
    this.finalExam,
  });

  Map<String, dynamic> toJson() => {
      'attendance': attendance,
      'checkpoint': checkpoint,
      'final_exam': finalExam,
    };

  factory GradeRequest.fromJson(Map<String, dynamic> json) {
    return GradeRequest(
      attendance: json['attendance']?.toDouble(),
      checkpoint: json['checkpoint']?.toDouble(),
      finalExam: json['final_exam']?.toDouble(),
    );
  }
}
