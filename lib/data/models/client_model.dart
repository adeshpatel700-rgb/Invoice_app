import 'package:hive/hive.dart';

import '../../domain/entities/client_entity.dart';

part 'client_model.g.dart';

@HiveType(typeId: 1)
class ClientModel extends HiveObject {
  ClientModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.gstin,
    required this.createdAt,
  });

  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String address;

  @HiveField(5)
  String gstin;

  @HiveField(6)
  DateTime createdAt;

  ClientEntity toEntity() {
    return ClientEntity(
      id: id,
      name: name,
      email: email,
      phone: phone,
      address: address,
      gstin: gstin,
      createdAt: createdAt,
    );
  }

  static ClientModel fromEntity(ClientEntity entity) {
    return ClientModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      phone: entity.phone,
      address: entity.address,
      gstin: entity.gstin,
      createdAt: entity.createdAt,
    );
  }
}
