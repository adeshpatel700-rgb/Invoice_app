import '../entities/business_settings_entity.dart';

abstract class SettingsRepository {
  Future<BusinessSettingsEntity> getSettings();
  Future<void> saveSettings(BusinessSettingsEntity settings);
}
