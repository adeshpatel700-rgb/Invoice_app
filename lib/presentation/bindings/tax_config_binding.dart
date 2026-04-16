import 'package:get/get.dart';

import '../controllers/tax_config_controller.dart';

class TaxConfigBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaxConfigController>(() => TaxConfigController(Get.find()));
  }
}
