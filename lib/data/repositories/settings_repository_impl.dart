import '../../core/constants/app_constants.dart';
import '../../domain/entities/business_settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';
import '../models/business_settings_model.dart';
import '../services/hive_storage_service.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._storageService);

  final HiveStorageService _storageService;

  @override
  Future<BusinessSettingsEntity> getSettings() async {
    try {
      BusinessSettingsModel? model = _storageService.settingsBox.get(
        AppConstants.businessSettingsKey,
      );
      if (model == null) {
        model = BusinessSettingsModel.defaults();
        await _storageService.settingsBox.put(
          AppConstants.businessSettingsKey,
          model,
        );
      }
      return model.toEntity();
    } catch (error) {
      throw Exception('Failed to get settings: $error');
    }
  }

  @override
  Future<void> saveSettings(BusinessSettingsEntity settings) async {
    try {
      await _storageService.settingsBox.put(
        AppConstants.businessSettingsKey,
        BusinessSettingsModel.fromEntity(settings),
      );
    } catch (error) {
      throw Exception('Failed to save settings: $error');
    }
  }
}
