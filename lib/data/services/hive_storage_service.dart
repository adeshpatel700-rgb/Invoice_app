import 'package:hive_flutter/hive_flutter.dart';

import '../../core/constants/hive_boxes.dart';
import '../models/business_settings_model.dart';
import '../models/client_model.dart';
import '../models/invoice_model.dart';
import '../models/line_item_model.dart';
import '../models/tax_config_model.dart';

class HiveStorageService {
  Box<ClientModel>? _clientsBox;
  Box<InvoiceModel>? _invoicesBox;
  Box<BusinessSettingsModel>? _settingsBox;
  Box<TaxConfigModel>? _taxConfigBox;
  Box<dynamic>? _metaBox;

  Future<void> init() async {
    await Hive.initFlutter();
    _registerAdapters();
    await openBoxes();
  }

  Box<ClientModel> get clientsBox => _clientsBox!;
  Box<InvoiceModel> get invoicesBox => _invoicesBox!;
  Box<BusinessSettingsModel> get settingsBox => _settingsBox!;
  Box<TaxConfigModel> get taxConfigBox => _taxConfigBox!;
  Box<dynamic> get metaBox => _metaBox!;

  Future<void> openBoxes() async {
    if (_clientsBox == null || !_clientsBox!.isOpen) {
      _clientsBox = await Hive.openBox<ClientModel>(HiveBoxes.clients);
    }
    if (_invoicesBox == null || !_invoicesBox!.isOpen) {
      _invoicesBox = await Hive.openBox<InvoiceModel>(HiveBoxes.invoices);
    }
    if (_settingsBox == null || !_settingsBox!.isOpen) {
      _settingsBox = await Hive.openBox<BusinessSettingsModel>(
        HiveBoxes.settings,
      );
    }
    if (_taxConfigBox == null || !_taxConfigBox!.isOpen) {
      _taxConfigBox = await Hive.openBox<TaxConfigModel>(
        HiveBoxes.taxConfig,
      );
    }
    if (_metaBox == null || !_metaBox!.isOpen) {
      _metaBox = await Hive.openBox<dynamic>(HiveBoxes.meta);
    }
  }

  Future<void> closeBoxes() async {
    if (_clientsBox?.isOpen ?? false) {
      await _clientsBox!.close();
    }
    if (_invoicesBox?.isOpen ?? false) {
      await _invoicesBox!.close();
    }
    if (_settingsBox?.isOpen ?? false) {
      await _settingsBox!.close();
    }
    if (_taxConfigBox?.isOpen ?? false) {
      await _taxConfigBox!.close();
    }
    if (_metaBox?.isOpen ?? false) {
      await _metaBox!.close();
    }
  }

  void _registerAdapters() {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(LineItemModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ClientModelAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(InvoiceModelAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) {
      Hive.registerAdapter(InvoiceStatusModelAdapter());
    }
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(BusinessSettingsModelAdapter());
    }
    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(TaxConfigModelAdapter());
    }
  }
}
