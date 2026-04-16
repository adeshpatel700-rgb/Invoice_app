import '../../core/constants/app_constants.dart';
import '../../domain/entities/tax_config_entity.dart';
import '../../domain/repositories/tax_config_repository.dart';
import '../models/tax_config_model.dart';
import '../services/hive_storage_service.dart';

class TaxConfigRepositoryImpl implements TaxConfigRepository {
  TaxConfigRepositoryImpl(this._storageService);

  final HiveStorageService _storageService;

  @override
  Future<TaxConfigEntity> getConfig() async {
    try {
      TaxConfigModel? model = _storageService.taxConfigBox.get(
        AppConstants.taxConfigKey,
      );
      if (model == null) {
        model = TaxConfigModel.defaults();
        await _storageService.taxConfigBox.put(
          AppConstants.taxConfigKey,
          model,
        );
      }
      return model.toEntity();
    } catch (error) {
      throw Exception('Failed to get tax config: $error');
    }
  }

  @override
  Future<void> saveConfig(TaxConfigEntity config) async {
    try {
      await _storageService.taxConfigBox.put(
        AppConstants.taxConfigKey,
        TaxConfigModel.fromEntity(config),
      );
    } catch (error) {
      throw Exception('Failed to save tax config: $error');
    }
  }
}
