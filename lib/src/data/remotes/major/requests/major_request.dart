class MajorRequest {
  final String name;
  final int departmentId;

  MajorRequest({required this.name, required this.departmentId});

  factory MajorRequest.fromJson(Map<String, dynamic> json) {
    return MajorRequest(
      name: json['name'] as String,
      departmentId: json['department_id'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'department_id': departmentId};
  }
}
