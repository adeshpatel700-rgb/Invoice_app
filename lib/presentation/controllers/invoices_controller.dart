import 'package:get/get.dart';

import '../../domain/entities/invoice_entity.dart';
import '../../domain/use_cases/invoice_use_cases.dart';
import '../../routes/app_routes.dart';
import 'nav_controller.dart';

class InvoicesController extends GetxController {
  InvoicesController(this._invoiceUseCases);

  final InvoiceUseCases _invoiceUseCases;

  final RxBool isLoading = true.obs;
  final RxList<InvoiceEntity> invoices = <InvoiceEntity>[].obs;
  final RxList<InvoiceEntity> visibleInvoices = <InvoiceEntity>[].obs;
  final Rx<InvoiceStatusEntity?> statusFilter = Rx<InvoiceStatusEntity?>(null);

  @override
  void onInit() {
    super.onInit();
    loadInvoices();
  }

  @override
  void onReady() {
    super.onReady();
    Get.find<NavController>().syncWithRoute(AppRoutes.invoices);
  }

  Future<void> loadInvoices() async {
    try {
      isLoading.value = true;
      invoices.assignAll(await _invoiceUseCases.getInvoices());
      _applyFilter();
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void setFilter(InvoiceStatusEntity? status) {
    statusFilter.value = status;
    _applyFilter();
  }

  void _applyFilter() {
    final InvoiceStatusEntity? filter = statusFilter.value;
    if (filter == null) {
      visibleInvoices.assignAll(invoices);
    } else {
      visibleInvoices.assignAll(
        invoices.where((InvoiceEntity item) => item.status == filter),
      );
    }

    visibleInvoices.sort(
      (InvoiceEntity a, InvoiceEntity b) =>
          b.issuedDate.compareTo(a.issuedDate),
    );
  }

  Future<void> togglePaidStatus(InvoiceEntity invoice) async {
    final InvoiceStatusEntity nextStatus =
        invoice.status == InvoiceStatusEntity.paid
            ? InvoiceStatusEntity.unpaid
            : InvoiceStatusEntity.paid;
    await _invoiceUseCases.updateStatus(invoice.id, nextStatus);
    await loadInvoices();
  }

  void goToCreateInvoice() {
    Get.toNamed(AppRoutes.createInvoice)?.then((dynamic _) => loadInvoices());
  }

  void goToDetail(String id, {String? heroSource}) {
    Get.toNamed(
      AppRoutes.invoiceDetail,
      arguments: <String, dynamic>{'invoiceId': id, 'heroSource': heroSource},
    )?.then((dynamic _) => loadInvoices());
  }
}
