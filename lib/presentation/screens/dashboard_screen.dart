import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/extensions/format_extensions.dart';
import '../../core/utils/layout_utils.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../routes/app_routes.dart';
import '../controllers/dashboard_controller.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/app_shimmer_list.dart';
import '../widgets/invoice_card.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double pagePadding = LayoutUtils.pagePadding(context);
    final bool isTablet = LayoutUtils.isTablet(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(AppStrings.dashboard),
            Text(
              DateFormat('EEEE, d MMM y').format(DateTime.now()),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: <Widget>[
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.search),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.reports),
            icon: const Icon(Icons.bar_chart_rounded),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const AppShimmerList();
        }

        return RefreshIndicator(
          onRefresh: controller.loadDashboard,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              pagePadding,
              pagePadding,
              pagePadding,
              pagePadding + 96,
            ),
            physics: const AlwaysScrollableScrollPhysics(),
            children: <Widget>[
              _buildStatsGrid(context, isTablet),
              const SizedBox(height: AppConstants.spacing24),
              Text(
                AppStrings.recentInvoices,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppConstants.spacing12),
              if (controller.recentInvoices.isEmpty)
                AppEmptyState(
                  icon: Icons.receipt_outlined,
                  title: AppStrings.noInvoicesFound,
                  subtitle: 'Create your first invoice to see quick insights.',
                  ctaLabel: AppStrings.createInvoice,
                  onTap: () => Get.toNamed(AppRoutes.createInvoice),
                )
              else
                ...controller.recentInvoices.map(
                  (InvoiceEntity invoice) => InvoiceCard(
                    invoice: invoice,
                    heroTag: 'dashboard_invoice_${invoice.id}',
                    onTap: () => Get.toNamed(
                      AppRoutes.invoiceDetail,
                      arguments: <String, dynamic>{
                        'invoiceId': invoice.id,
                        'heroSource': 'dashboard',
                      },
                    )?.then((dynamic _) => controller.loadDashboard()),
                  ),
                ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed(
          AppRoutes.createInvoice,
        )?.then((dynamic _) => controller.loadDashboard()),
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.quickCreateInvoice),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }

  Widget _buildStatsGrid(BuildContext context, bool isTablet) {
    final List<Widget> cards = <Widget>[
      StatCard(
        title: AppStrings.totalInvoices,
        value: '${controller.totalInvoices.value}',
        icon: Icons.receipt_long,
        accent: AppColors.primary,
      ),
      StatCard(
        title: AppStrings.paidInvoices,
        value: '${controller.paidInvoices.value}',
        icon: Icons.task_alt,
        accent: AppColors.success,
      ),
      StatCard(
        title: AppStrings.unpaidInvoices,
        value: '${controller.unpaidInvoices.value}',
        icon: Icons.pending_actions,
        accent: AppColors.warning,
      ),
      StatCard(
        title: AppStrings.totalRevenue,
        value: controller.revenue.value.toCurrency('INR'),
        icon: Icons.currency_rupee,
        accent: AppColors.secondary,
      ),
    ];

    return GridView.count(
      crossAxisCount: isTablet ? 4 : 2,
      childAspectRatio: isTablet ? 1.9 : 1.25,
      shrinkWrap: true,
      crossAxisSpacing: AppConstants.spacing12,
      mainAxisSpacing: AppConstants.spacing12,
      physics: const NeverScrollableScrollPhysics(),
      children: cards,
    );
  }
}
