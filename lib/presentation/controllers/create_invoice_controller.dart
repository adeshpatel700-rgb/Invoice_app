import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../core/utils/tax_utils.dart';
import '../../domain/entities/business_settings_entity.dart';
import '../../domain/entities/client_entity.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../domain/entities/line_item_entity.dart';
import '../../domain/entities/tax_config_entity.dart';
import '../../domain/use_cases/client_use_cases.dart';
import '../../domain/use_cases/invoice_use_cases.dart';
import '../../domain/use_cases/settings_use_cases.dart';

class LineItemInput {
  LineItemInput()
    : descriptionController = TextEditingController(),
      quantityController = TextEditingController(text: '1'),
      rateController = TextEditingController(text: '0');

  final TextEditingController descriptionController;
  final TextEditingController quantityController;
  final TextEditingController rateController;

  double get quantity => double.tryParse(quantityController.text.trim()) ?? 0;
  double get rate => double.tryParse(rateController.text.trim()) ?? 0;
  double get amount => quantity * rate;

  void dispose() {
    descriptionController.dispose();
    quantityController.dispose();
    rateController.dispose();
  }
}

class CreateInvoiceController extends GetxController {
  CreateInvoiceController(
    this._clientUseCases,
    this._invoiceUseCases,
    this._settingsUseCases,
  );

  final ClientUseCases _clientUseCases;
  final InvoiceUseCases _invoiceUseCases;
  final SettingsUseCases _settingsUseCases;
  final Uuid _uuid = const Uuid();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RxBool isLoading = true.obs;
  final RxBool isSaving = false.obs;

  final RxList<ClientEntity> clients = <ClientEntity>[].obs;
  final Rxn<ClientEntity> selectedClient = Rxn<ClientEntity>();
  final RxList<LineItemInput> lineItems = <LineItemInput>[].obs;

  final TextEditingController discountController = TextEditingController(
    text: '0',
  );
  final TextEditingController taxController = TextEditingController(text: '0');
  final TextEditingController notesController = TextEditingController();

  final Rx<DateTime> dueDate = DateTime.now().add(const Duration(days: 15)).obs;
  final RxString currency = 'INR'.obs;
  final RxBool isInterstate = false.obs;

  final RxDouble subtotal = 0.0.obs;
  final RxDouble taxAmount = 0.0.obs;
  final RxDouble total = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      isLoading.value = true;
      final results = await Future.wait<dynamic>(<Future<dynamic>>[
        _clientUseCases.getClients(),
        _settingsUseCases.getSettings(),
        _settingsUseCases.getTaxConfig(),
      ]);

      clients.assignAll(results[0] as List<ClientEntity>);
      final BusinessSettingsEntity settingsEntity =
          results[1] as BusinessSettingsEntity;
      final TaxConfigEntity taxConfig = results[2] as TaxConfigEntity;

      currency.value = settingsEntity.defaultCurrency;
      taxController.text = taxConfig.selectedTaxPercent.toStringAsFixed(0);
      isInterstate.value = taxConfig.isInterstate;

      addLineItem();
      _addCalcListeners();
      recalculate();
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void _addCalcListeners() {
    discountController.addListener(recalculate);
    taxController.addListener(recalculate);
  }

  void selectClient(String clientId) {
    selectedClient.value = clients.firstWhereOrNull(
      (ClientEntity c) => c.id == clientId,
    );
  }

  void addLineItem() {
    final LineItemInput item = LineItemInput();
    item.quantityController.addListener(recalculate);
    item.rateController.addListener(recalculate);
    lineItems.add(item);
    recalculate();
  }

  void removeLineItem(int index) {
    if (lineItems.length == 1) {
      return;
    }
    final LineItemInput removed = lineItems.removeAt(index);
    removed.dispose();
    recalculate();
  }

  void toggleInterstate(bool value) {
    isInterstate.value = value;
  }

  void setDueDate(DateTime value) {
    dueDate.value = value;
  }

  void recalculate() {
    final List<double> amounts = lineItems
        .map((LineItemInput e) => e.amount)
        .toList();
    final double currentSubtotal = TaxUtils.subtotalFromItems(amounts);
    final double discount =
        double.tryParse(discountController.text.trim()) ?? 0;
    final double tax = double.tryParse(taxController.text.trim()) ?? 0;

    subtotal.value = currentSubtotal;
    final double taxable = TaxUtils.taxableAmount(currentSubtotal, discount);
    taxAmount.value = TaxUtils.taxAmount(taxable, tax);
    total.value = taxable + taxAmount.value;
  }

  Future<void> saveAsDraft() async {
    await _save(InvoiceStatusEntity.draft);
  }

  Future<void> saveAsUnpaid() async {
    await _save(InvoiceStatusEntity.unpaid);
  }

  Future<void> saveAsPaid() async {
    await _save(InvoiceStatusEntity.paid);
  }

  Future<void> _save(InvoiceStatusEntity status) async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    if (selectedClient.value == null) {
      Get.snackbar('Validation', 'Please select a client');
      return;
    }

    final List<LineItemEntity> entities = lineItems
        .where(
          (LineItemInput item) =>
              item.descriptionController.text.trim().isNotEmpty,
        )
        .map(
          (LineItemInput item) => LineItemEntity(
            description: item.descriptionController.text.trim(),
            quantity: item.quantity,
            rate: item.rate,
            amount: item.amount,
          ),
        )
        .where((LineItemEntity item) => item.quantity > 0)
        .toList();

    if (entities.isEmpty) {
      Get.snackbar('Validation', 'Add at least one valid line item');
      return;
    }

    try {
      isSaving.value = true;
      final String invoiceNumber = await _invoiceUseCases.nextInvoiceNumber();
      final ClientEntity client = selectedClient.value!;
      final double discount =
          double.tryParse(discountController.text.trim()) ?? 0;
      final double tax = double.tryParse(taxController.text.trim()) ?? 0;

      final InvoiceEntity entity = InvoiceEntity(
        id: _uuid.v4(),
        invoiceNumber: invoiceNumber,
        clientId: client.id,
        clientSnapshot: <String, String>{
          'name': client.name,
          'address': client.address,
          'gstin': client.gstin,
          'email': client.email,
          'phone': client.phone,
        },
        items: entities,
        subtotal: subtotal.value,
        discountPercent: discount,
        taxPercent: tax,
        taxAmount: taxAmount.value,
        total: total.value,
        status: status,
        issuedDate: DateTime.now(),
        dueDate: dueDate.value,
        notes: notesController.text.trim(),
        currency: currency.value,
        isInterstate: isInterstate.value,
      );

      await _invoiceUseCases.upsertInvoice(entity);
      Get.back(result: true);
      Get.snackbar('Success', 'Invoice created');
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    discountController.dispose();
    taxController.dispose();
    notesController.dispose();
    for (final LineItemInput item in lineItems) {
      item.dispose();
    }
    super.onClose();
  }
}
