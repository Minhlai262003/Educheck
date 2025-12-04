class SubjectOffersRequest {
  final int subjectId;
  final int classesId;
  final int semesterId;
  final int teacherId;
  final String? startDate;
  final String? endDate;

  SubjectOffersRequest({
    required this.subjectId,
    required this.classesId,
    required this.semesterId,
    required this.teacherId,
    required this.startDate,
    required this.endDate,
  });

  factory SubjectOffersRequest.fromJson(Map<String, dynamic> json) {
    return SubjectOffersRequest(
      subjectId: json['subject_id'] as int,
      classesId: json['classes_id'] as int,
      semesterId: json['semester_id'] as int,
      teacherId: json['teacher_id'] as int,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subject_id': subjectId,
      'classes_id': classesId,
      'semester_id': semesterId,
      'teacher_id': teacherId,
      'start_date': startDate,
      'end_date': endDate,
    };
  }
}
