import 'package:get/get.dart';

import '../../routes/app_routes.dart';

class NavController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  final List<String> _routes = <String>[
    AppRoutes.dashboard,
    AppRoutes.clients,
    AppRoutes.invoices,
    AppRoutes.settings,
  ];

  // Call this from onReady() in each screen's controller, NOT from build()
  void syncWithRoute(String route) {
    final int index = _routes.indexOf(route);
    if (index >= 0 && index != selectedIndex.value) {
      selectedIndex.value = index;
    }
  }

  void onTap(int index) {
    if (index == selectedIndex.value) {
      return;
    }
    selectedIndex.value = index;
    Get.offNamed(_routes[index]);
  }
}
