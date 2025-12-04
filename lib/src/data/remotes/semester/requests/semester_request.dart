class SemesterRequest {
  final String name;
  final int batchId;
  final String startDate;
  final String endDate;

  SemesterRequest({required this.name, required this.batchId, required this.startDate, required this.endDate});

  factory SemesterRequest.fromJson(Map<String, dynamic> json) {
    return SemesterRequest(
      name: json['name'] as String,
      batchId: json['batch_id'] as int,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'batch_id': batchId, 'start_date': startDate, 'end_date': endDate};
  }
}
