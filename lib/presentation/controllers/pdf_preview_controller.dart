import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:printing/printing.dart';

import '../../core/utils/file_utils.dart';
import '../../core/utils/pdf_invoice_builder.dart';
import '../../domain/entities/business_settings_entity.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../domain/use_cases/invoice_use_cases.dart';
import '../../domain/use_cases/settings_use_cases.dart';

class PdfPreviewController extends GetxController {
  PdfPreviewController(this._invoiceUseCases, this._settingsUseCases);

  final InvoiceUseCases _invoiceUseCases;
  final SettingsUseCases _settingsUseCases;

  final RxBool isLoading = true.obs;
  final Rxn<InvoiceEntity> invoice = Rxn<InvoiceEntity>();
  final Rxn<BusinessSettingsEntity> settings = Rxn<BusinessSettingsEntity>();
  final Rxn<Uint8List> pdfBytes = Rxn<Uint8List>();
  final RxnString invoiceNumber = RxnString();
  final RxString errorMessage = ''.obs;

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
    loadPdf();
  }

  Future<void> loadPdf() async {
    final String? invoiceId = _invoiceId;
    if (invoiceId == null || invoiceId.isEmpty) {
      isLoading.value = false;
      pdfBytes.value = null;
      invoiceNumber.value = null;
      errorMessage.value = 'Invoice not found for PDF preview.';
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      final List<dynamic> results =
          await Future.wait<dynamic>(<Future<dynamic>>[
            _invoiceUseCases.getInvoiceById(invoiceId),
            _settingsUseCases.getSettings(),
          ]);
      invoice.value = results[0] as InvoiceEntity?;
      settings.value = results[1] as BusinessSettingsEntity;

      final InvoiceEntity? inv = invoice.value;
      final BusinessSettingsEntity? set = settings.value;
      if (inv == null || set == null) {
        pdfBytes.value = null;
        invoiceNumber.value = null;
        errorMessage.value = 'Invoice data unavailable for PDF preview.';
        return;
      }

      invoiceNumber.value = inv.invoiceNumber;

      pdfBytes.value = await PdfInvoiceBuilder.buildInvoicePdf(
        invoice: inv,
        settings: set,
      );
    } catch (error) {
      pdfBytes.value = null;
      invoiceNumber.value = null;
      errorMessage.value = error.toString();
      Get.snackbar('PDF Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> downloadPdf() async {
    try {
      final InvoiceEntity? inv = invoice.value;
      final Uint8List? bytes = pdfBytes.value;
      if (inv == null || bytes == null) {
        Get.snackbar('PDF Error', 'Invoice data is unavailable');
        return;
      }
      final String fileName = FileUtils.invoiceFileName(
        inv.invoiceNumber,
        inv.clientSnapshot['name'] ?? 'Client',
      );

      // Open native save/print sheet so user can pick a visible location.
      await Printing.layoutPdf(name: fileName, onLayout: (_) async => bytes);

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
      final Uint8List? bytes = pdfBytes.value;
      if (inv == null || bytes == null) {
        Get.snackbar('PDF Error', 'Invoice data is unavailable');
        return;
      }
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
}
