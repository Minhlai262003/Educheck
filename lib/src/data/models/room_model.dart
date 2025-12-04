import 'package:educheck_web/src/domain/entities/room_entity.dart';

class RoomModel {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  RoomModel({this.id, this.name, this.createdAt, this.updatedAt});

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'],
      name: json['name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };

  RoomEntity toEntity() {
    return RoomEntity(
      id: id,
      name: name,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
