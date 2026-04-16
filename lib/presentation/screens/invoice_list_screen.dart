import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/invoice_entity.dart';
import '../controllers/invoices_controller.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/app_shimmer_list.dart';
import '../widgets/invoice_card.dart';

class InvoiceListScreen extends GetView<InvoicesController> {
  const InvoiceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.invoices)),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  _filterChip(context, 'All', null, controller),
                  const SizedBox(width: AppConstants.spacing8),
                  _filterChip(
                    context,
                    AppStrings.paid,
                    InvoiceStatusEntity.paid,
                    controller,
                  ),
                  const SizedBox(width: AppConstants.spacing8),
                  _filterChip(
                    context,
                    AppStrings.unpaid,
                    InvoiceStatusEntity.unpaid,
                    controller,
                  ),
                  const SizedBox(width: AppConstants.spacing8),
                  _filterChip(
                    context,
                    AppStrings.draft,
                    InvoiceStatusEntity.draft,
                    controller,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacing16),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const AppShimmerList();
                }

                if (controller.visibleInvoices.isEmpty) {
                  return AppEmptyState(
                    icon: Icons.description_outlined,
                    title: AppStrings.noInvoicesFound,
                    subtitle: 'Create invoices to track payments and revenue.',
                    ctaLabel: AppStrings.createInvoice,
                    onTap: controller.goToCreateInvoice,
                  );
                }

                return RefreshIndicator(
                  onRefresh: controller.loadInvoices,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: controller.visibleInvoices.length,
                    itemBuilder: (BuildContext context, int index) {
                      final InvoiceEntity invoice =
                          controller.visibleInvoices[index];
                      return InvoiceCard(
                        invoice: invoice,
                        heroTag: 'list_invoice_${invoice.id}',
                        onTap: () => controller.goToDetail(
                          invoice.id,
                          heroSource: 'list',
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: controller.goToCreateInvoice,
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.createInvoice),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }

  Widget _filterChip(
    BuildContext context,
    String label,
    InvoiceStatusEntity? status,
    InvoicesController controller,
  ) {
    return Obx(() {
      final bool isSelected = controller.statusFilter.value == status;
      return ChoiceChip(
        label: Text(label),
        selected: isSelected,
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
        onSelected: (_) => controller.setFilter(status),
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.divider,
        ),
        showCheckmark: false,
      );
    });
  }
}
