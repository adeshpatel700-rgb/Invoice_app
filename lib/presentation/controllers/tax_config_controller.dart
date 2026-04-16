import 'package:get/get.dart';

import '../../domain/entities/tax_config_entity.dart';
import '../../domain/use_cases/settings_use_cases.dart';

class TaxConfigController extends GetxController {
  TaxConfigController(this._settingsUseCases);

  final SettingsUseCases _settingsUseCases;

  final RxBool isLoading = true.obs;
  final RxBool isSaving = false.obs;
  final RxBool isInterstate = false.obs;
  final RxDouble selectedTaxPercent = 18.0.obs;
  final RxList<double> slabs = <double>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadConfig();
  }

  Future<void> loadConfig() async {
    try {
      isLoading.value = true;
      final TaxConfigEntity config = await _settingsUseCases.getTaxConfig();
      slabs.assignAll(config.slabs);
      isInterstate.value = config.isInterstate;
      selectedTaxPercent.value = config.selectedTaxPercent;
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void updateInterstate(bool value) {
    isInterstate.value = value;
  }

  void updateSelectedTax(double value) {
    selectedTaxPercent.value = value;
  }

  Future<void> saveConfig() async {
    try {
      isSaving.value = true;
      final TaxConfigEntity config = TaxConfigEntity(
        slabs: slabs,
        isInterstate: isInterstate.value,
        selectedTaxPercent: selectedTaxPercent.value,
      );
      await _settingsUseCases.saveTaxConfig(config);
      Get.snackbar('Saved', 'Tax configuration updated');
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isSaving.value = false;
    }
  }
}
