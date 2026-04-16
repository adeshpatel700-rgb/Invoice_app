import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/entities/tax_config_entity.dart';

part 'tax_config_model.g.dart';

@HiveType(typeId: 5)
class TaxConfigModel extends HiveObject {
  TaxConfigModel({
    required this.slabs,
    required this.isInterstate,
    required this.selectedTaxPercent,
  });

  @HiveField(0)
  List<double> slabs;

  @HiveField(1)
  bool isInterstate;

  @HiveField(2)
  double selectedTaxPercent;

  TaxConfigEntity toEntity() {
    return TaxConfigEntity(
      slabs: slabs,
      isInterstate: isInterstate,
      selectedTaxPercent: selectedTaxPercent,
    );
  }

  static TaxConfigModel fromEntity(TaxConfigEntity entity) {
    return TaxConfigModel(
      slabs: entity.slabs,
      isInterstate: entity.isInterstate,
      selectedTaxPercent: entity.selectedTaxPercent,
    );
  }

  factory TaxConfigModel.defaults() {
    return TaxConfigModel(
      slabs: List<double>.from(AppConstants.gstSlabs),
      isInterstate: false,
      selectedTaxPercent: AppConstants.defaultTaxPercent,
    );
  }
}
