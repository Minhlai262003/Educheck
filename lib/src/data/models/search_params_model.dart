class SearchParamsModel {
  final String? query;
  final Map<String, dynamic>? filters;
  final int? perPage;
  final int? page;

  SearchParamsModel({this.query, this.filters, this.perPage, this.page});
}
