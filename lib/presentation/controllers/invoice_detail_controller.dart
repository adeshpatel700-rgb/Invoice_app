import 'dart:typed_data';

import 'package:get/get.dart';

import '../../core/utils/file_utils.dart';
import '../../core/utils/pdf_invoice_builder.dart';
import '../../domain/entities/business_settings_entity.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../domain/use_cases/invoice_use_cases.dart';
import '../../domain/use_cases/settings_use_cases.dart';
import '../../routes/app_routes.dart';

class InvoiceDetailController extends GetxController {
  InvoiceDetailController(this._invoiceUseCases, this._settingsUseCases);

  final InvoiceUseCases _invoiceUseCases;
  final SettingsUseCases _settingsUseCases;

  final RxBool isLoading = true.obs;
  final Rxn<InvoiceEntity> invoice = Rxn<InvoiceEntity>();
  final Rxn<BusinessSettingsEntity> settings = Rxn<BusinessSettingsEntity>();

  String? get _invoiceId {
    final dynamic args = Get.arguments;
    if (args is Map<String, dynamic>) {
      return args['invoiceId'] as String?;
    }
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    final String? invoiceId = _invoiceId;
    if (invoiceId == null || invoiceId.isEmpty) {
      invoice.value = null;
      settings.value = null;
      isLoading.value = false;
      Get.snackbar('Navigation Error', 'Invoice not found');
      return;
    }

    try {
      isLoading.value = true;
      final List<dynamic> results =
          await Future.wait<dynamic>(<Future<dynamic>>[
            _invoiceUseCases.getInvoiceById(invoiceId),
            _settingsUseCases.getSettings(),
          ]);
      invoice.value = results[0] as InvoiceEntity?;
      settings.value = results[1] as BusinessSettingsEntity;
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleStatus() async {
    final InvoiceEntity? current = invoice.value;
    if (current == null) {
      return;
    }

    final InvoiceStatusEntity nextStatus =
        current.status == InvoiceStatusEntity.paid
        ? InvoiceStatusEntity.unpaid
        : InvoiceStatusEntity.paid;

    await _invoiceUseCases.updateStatus(current.id, nextStatus);
    await loadData();
  }

  Future<void> deleteInvoice() async {
    final String? id = _invoiceId;
    if (id == null) {
      return;
    }
    try {
      await _invoiceUseCases.deleteInvoice(id);
      Get.back(result: true);
      Get.snackbar(
        'Deleted',
        'Invoice has been deleted',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (error) {
      Get.snackbar('Error', error.toString());
    }
  }

  void openPdfPreview() {
    final String? invoiceId = _invoiceId;
    if (invoiceId == null || invoiceId.isEmpty) {
      Get.snackbar('Navigation Error', 'Invoice not found');
      return;
    }

    Get.toNamed(
      AppRoutes.pdfPreview,
      arguments: <String, dynamic>{'invoiceId': invoiceId},
    );
  }

  Future<void> downloadPdf() async {
    try {
      final InvoiceEntity? inv = invoice.value;
      if (inv == null) {
        Get.snackbar('PDF Error', 'Invoice data unavailable');
        return;
      }

      final Uint8List bytes = await _buildPdfBytes();
      final String fileName = FileUtils.invoiceFileName(
        inv.invoiceNumber,
        inv.clientSnapshot['name'] ?? 'Client',
      );

      final file = await FileUtils.savePdf(bytes, fileName);
      Get.snackbar(
        'PDF Saved',
        'Saved at ${file.path}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
      );
    } catch (error) {
      Get.snackbar('PDF Error', error.toString());
    }
  }

  Future<void> sharePdf() async {
    try {
      final InvoiceEntity? inv = invoice.value;
      if (inv == null) {
        Get.snackbar('PDF Error', 'Invoice data unavailable');
        return;
      }

      final Uint8List bytes = await _buildPdfBytes();
      final String fileName = FileUtils.invoiceFileName(
        inv.invoiceNumber,
        inv.clientSnapshot['name'] ?? 'Client',
      );
      final file = await FileUtils.savePdf(bytes, fileName);
      await FileUtils.shareFile(file, text: inv.invoiceNumber);
    } catch (error) {
      Get.snackbar('PDF Error', error.toString());
    }
  }

  Future<Uint8List> _buildPdfBytes() async {
    final InvoiceEntity? inv = invoice.value;
    final BusinessSettingsEntity? set = settings.value;
    if (inv == null || set == null) {
      throw Exception('Invoice data unavailable');
    }
    return PdfInvoiceBuilder.buildInvoicePdf(invoice: inv, settings: set);
  }
}
