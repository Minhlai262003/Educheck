class KeyWordEntity {
  int? currentPage;
  String? keyValue;
  Map<String, dynamic> filterSearch;

  KeyWordEntity({
    this.currentPage,
    this.keyValue,
    Map<String, dynamic>? filterSearch,
  }) : filterSearch = filterSearch ?? {};

  factory KeyWordEntity.fromJson(Map<String, dynamic> json) {
    return KeyWordEntity(
      currentPage: json['currentPage'] as int?,
      keyValue: json['keyValue'] as String?,
      filterSearch: Map<String, dynamic>.from(json['filterSearch'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'keyValue': keyValue,
      'filterSearch': filterSearch,
    };
  }
}
