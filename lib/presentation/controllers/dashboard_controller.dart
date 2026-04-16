import 'package:get/get.dart';

import '../../domain/entities/invoice_entity.dart';
import '../../domain/use_cases/invoice_use_cases.dart';
import '../../routes/app_routes.dart';
import 'nav_controller.dart';

class DashboardController extends GetxController {
  DashboardController(this._invoiceUseCases);

  final InvoiceUseCases _invoiceUseCases;

  final RxBool isLoading = true.obs;
  final RxInt totalInvoices = 0.obs;
  final RxInt paidInvoices = 0.obs;
  final RxInt unpaidInvoices = 0.obs;
  final RxDouble revenue = 0.0.obs;
  final RxList<InvoiceEntity> recentInvoices = <InvoiceEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  @override
  void onReady() {
    super.onReady();
    Get.find<NavController>().syncWithRoute(AppRoutes.dashboard);
  }

  Future<void> loadDashboard() async {
    try {
      isLoading.value = true;
      final List<InvoiceEntity> invoices = await _invoiceUseCases.getInvoices();

      totalInvoices.value = invoices.length;
      paidInvoices.value = invoices
          .where((InvoiceEntity i) => i.status == InvoiceStatusEntity.paid)
          .length;
      unpaidInvoices.value = invoices
          .where((InvoiceEntity i) => i.status != InvoiceStatusEntity.paid)
          .length;
      revenue.value = invoices
          .where((InvoiceEntity i) => i.status == InvoiceStatusEntity.paid)
          .fold(0, (double sum, InvoiceEntity i) => sum + i.total);
      recentInvoices.assignAll(invoices.take(5));
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
