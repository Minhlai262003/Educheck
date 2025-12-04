class BaseResponse<T> {
  bool? success;
  String? message;
  T? data;

  BaseResponse(this.data, this.success, this.message);

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return BaseResponse<T>(
      json['data'] != null ? fromJsonT(json['data']) : null,
      json['success'] as bool?,
      json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) {
    return {
      'success': success,
      'message': message,
      'data': data != null ? toJsonT(data as T) : null,
    };
  }
}
