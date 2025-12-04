class PaginatedResponse<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  PaginatedResponse({
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    final dataJsonList = json['data'] as List<dynamic>;

    List<T> items =
        dataJsonList
            .map((item) => fromJsonT(item as Map<String, dynamic>))
            .toList();

    return PaginatedResponse(
      data: items,
      currentPage: json['current_page'] as int,
      lastPage: json['last_page'] as int,
      perPage:
          json['per_page'] is int
              ? json['per_page'] as int
              : int.parse(json['per_page'].toString()),
      total: json['total'] as int,
    );
  }

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) toJsonT) {
    return {
      'data': {
        'data': data.map((e) => toJsonT(e)).toList(),
        'current_page': currentPage,
        'last_page': lastPage,
        'per_page': perPage,
        'total': total,
      },
    };
  }
}
