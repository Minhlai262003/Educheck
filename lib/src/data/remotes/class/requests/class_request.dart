class ClassRequest {
  final String name;
  final int majorId;
  final int batchId;

  ClassRequest({
    required this.name,
    required this.majorId,
    required this.batchId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'major_id': majorId,
      'batch_id': batchId,
    };
  }
}