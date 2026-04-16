import 'package:get/get.dart';

import '../../data/repositories/client_repository_impl.dart';
import '../../data/repositories/invoice_repository_impl.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../data/repositories/tax_config_repository_impl.dart';
import '../../data/services/hive_storage_service.dart';
import '../../domain/repositories/client_repository.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/repositories/tax_config_repository.dart';
import '../../domain/use_cases/client_use_cases.dart';
import '../../domain/use_cases/invoice_use_cases.dart';
import '../../domain/use_cases/report_use_cases.dart';
import '../../domain/use_cases/search_use_case.dart';
import '../../domain/use_cases/settings_use_cases.dart';
import '../controllers/nav_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    final HiveStorageService storageService = Get.find<HiveStorageService>();

    Get.lazyPut<ClientRepository>(
      () => ClientRepositoryImpl(storageService),
      fenix: true,
    );
    Get.lazyPut<InvoiceRepository>(
      () => InvoiceRepositoryImpl(storageService),
      fenix: true,
    );
    Get.lazyPut<SettingsRepository>(
      () => SettingsRepositoryImpl(storageService),
      fenix: true,
    );
    Get.lazyPut<TaxConfigRepository>(
      () => TaxConfigRepositoryImpl(storageService),
      fenix: true,
    );

    Get.lazyPut<ClientUseCases>(
      () => ClientUseCases(Get.find<ClientRepository>()),
      fenix: true,
    );
    Get.lazyPut<InvoiceUseCases>(
      () => InvoiceUseCases(Get.find<InvoiceRepository>()),
      fenix: true,
    );
    Get.lazyPut<SettingsUseCases>(
      () => SettingsUseCases(
        Get.find<SettingsRepository>(),
        Get.find<TaxConfigRepository>(),
      ),
      fenix: true,
    );
    Get.lazyPut<ReportUseCases>(
      () => ReportUseCases(Get.find<InvoiceUseCases>()),
      fenix: true,
    );
    Get.lazyPut<SearchUseCase>(
      () => SearchUseCase(
        Get.find<ClientUseCases>(),
        Get.find<InvoiceUseCases>(),
      ),
      fenix: true,
    );

    Get.put(NavController(), permanent: true);
  }
}
