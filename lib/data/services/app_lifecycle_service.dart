import 'package:flutter/widgets.dart';

import 'hive_storage_service.dart';

class AppLifecycleService with WidgetsBindingObserver {
  AppLifecycleService(this._storageService);

  final HiveStorageService _storageService;

  void initialize() {
    WidgetsBinding.instance.addObserver(this);
  }

  Future<void> disposeService() async {
    WidgetsBinding.instance.removeObserver(this);
    await _storageService.closeBoxes();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      _storageService.closeBoxes();
    } else if (state == AppLifecycleState.resumed) {
      _storageService.openBoxes();
    }
  }
}
