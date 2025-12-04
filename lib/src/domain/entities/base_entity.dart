class BaseEntity<T> {
  bool? success;
  String? message;
  T? data;

  BaseEntity(this.data, this.success, this.message);

  factory BaseEntity.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return BaseEntity<T>(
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
