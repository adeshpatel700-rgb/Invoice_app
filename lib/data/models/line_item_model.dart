import 'package:hive/hive.dart';

import '../../domain/entities/line_item_entity.dart';

part 'line_item_model.g.dart';

@HiveType(typeId: 0)
class LineItemModel extends HiveObject {
  LineItemModel({
    required this.description,
    required this.quantity,
    required this.rate,
    required this.amount,
  });

  @HiveField(0)
  String description;

  @HiveField(1)
  double quantity;

  @HiveField(2)
  double rate;

  @HiveField(3)
  double amount;

  LineItemEntity toEntity() {
    return LineItemEntity(
      description: description,
      quantity: quantity,
      rate: rate,
      amount: amount,
    );
  }

  static LineItemModel fromEntity(LineItemEntity entity) {
    return LineItemModel(
      description: entity.description,
      quantity: entity.quantity,
      rate: entity.rate,
      amount: entity.amount,
    );
  }
}
