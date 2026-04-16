import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../routes/app_routes.dart';

class SplashController extends GetxController {
  final RxDouble opacity = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _startFlow();
  }

  Future<void> _startFlow() async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    opacity.value = 1;
    await Future<void>.delayed(
      const Duration(seconds: AppConstants.splashDurationSeconds),
    );
    Get.offAllNamed(AppRoutes.dashboard);
  }
}
