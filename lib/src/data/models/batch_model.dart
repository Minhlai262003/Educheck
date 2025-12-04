import 'package:educheck_web/src/domain/entities/batch_entity.dart';

class BatchModel {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  BatchModel({this.id, this.name, this.createdAt, this.updatedAt});

  BatchModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  BatchEntity toEntity() {
    return BatchEntity(
      id: id,
      name: name,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
