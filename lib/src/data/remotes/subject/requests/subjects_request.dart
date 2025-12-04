class SubjectRequest {
  final String name;
  final int credit;
  final int majorId;

  SubjectRequest({
    required this.name,
    required this.credit,
    required this.majorId,
  });

  factory SubjectRequest.fromJson(Map<String, dynamic> json) {
    return SubjectRequest(
      name: json['name'],
      credit: json['credit'],
      majorId: json['major_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'credit': credit, 'major_id': majorId};
  }
}
