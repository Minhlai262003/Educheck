class SearchParamsEntity {
  final String? query;
  final Map<String, dynamic>? filters;
  final int? perPage;
  final int? page;

  SearchParamsEntity({this.query, this.filters, this.perPage, this.page});
}
