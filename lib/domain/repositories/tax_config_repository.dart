import '../entities/tax_config_entity.dart';

abstract class TaxConfigRepository {
  Future<TaxConfigEntity> getConfig();
  Future<void> saveConfig(TaxConfigEntity config);
}
