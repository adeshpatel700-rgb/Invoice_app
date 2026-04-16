import 'package:get/get.dart';

import '../../domain/entities/business_settings_entity.dart';
import '../../domain/entities/report_summary_entity.dart';
import '../../domain/use_cases/report_use_cases.dart';
import '../../domain/use_cases/settings_use_cases.dart';

class ReportsController extends GetxController {
  ReportsController(this._reportUseCases, this._settingsUseCases);

  final ReportUseCases _reportUseCases;
  final SettingsUseCases _settingsUseCases;

  final RxBool isLoading = true.obs;
  final RxString currency = 'INR'.obs;
  final Rxn<ReportSummaryEntity> summary = Rxn<ReportSummaryEntity>();

  @override
  void onInit() {
    super.onInit();
    loadReports();
  }

  Future<void> loadReports() async {
    try {
      isLoading.value = true;
      final List<dynamic> results = await Future.wait<dynamic>(
        <Future<dynamic>>[
          _reportUseCases.getSummary(),
          _settingsUseCases.getSettings(),
        ],
      );

      summary.value = results[0] as ReportSummaryEntity;
      currency.value = (results[1] as BusinessSettingsEntity).defaultCurrency;
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
