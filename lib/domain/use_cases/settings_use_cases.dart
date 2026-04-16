import '../entities/business_settings_entity.dart';
import '../entities/tax_config_entity.dart';
import '../repositories/settings_repository.dart';
import '../repositories/tax_config_repository.dart';

class SettingsUseCases {
  SettingsUseCases(this._settingsRepository, this._taxConfigRepository);

  final SettingsRepository _settingsRepository;
  final TaxConfigRepository _taxConfigRepository;

  Future<BusinessSettingsEntity> getSettings() =>
      _settingsRepository.getSettings();

  Future<void> saveSettings(BusinessSettingsEntity settings) =>
      _settingsRepository.saveSettings(settings);

  Future<TaxConfigEntity> getTaxConfig() => _taxConfigRepository.getConfig();

  Future<void> saveTaxConfig(TaxConfigEntity config) =>
      _taxConfigRepository.saveConfig(config);
}
