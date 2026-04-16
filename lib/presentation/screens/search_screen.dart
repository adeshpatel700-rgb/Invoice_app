import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/search_result_entity.dart';
import '../../routes/app_routes.dart';
import '../controllers/search_controller.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/app_shimmer_list.dart';

class SearchScreen extends GetView<InvoiceSearchController> {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.search)),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing16),
        child: Column(
          children: <Widget>[
            TextField(
              controller: controller.queryController,
              onChanged: controller.onQueryChanged,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Search clients and invoices',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: AppConstants.spacing16),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const AppShimmerList();
                }

                if (controller.query.value.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.search,
                          size: AppConstants.iconSizeXl,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: AppConstants.spacing12),
                        Text(
                          'Search Invoices & Clients',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppConstants.spacing8),
                        Text(
                          'Type a client name, phone, or invoice number.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  );
                }

                if (controller.results.isEmpty) {
                  return AppEmptyState(
                    icon: Icons.search_off_outlined,
                    title: AppStrings.noSearchResults,
                    subtitle: 'No matches found. Try a different search term.',
                    ctaLabel: 'Clear',
                    onTap: () {
                      controller.queryController.clear();
                      controller.onQueryChanged('');
                    },
                  );
                }

                return ListView.builder(
                  itemCount: controller.results.length,
                  itemBuilder: (BuildContext context, int index) {
                    final SearchResultEntity result = controller.results[index];
                    return Card(
                      child: ListTile(
                        leading: Icon(
                          result.type == SearchResultType.invoice
                              ? Icons.receipt_long
                              : Icons.person,
                        ),
                        title: Text(result.title),
                        subtitle: Text(result.subtitle),
                        trailing: Text(result.trailing ?? ''),
                        onTap: () {
                          if (result.type == SearchResultType.invoice) {
                            Get.toNamed(
                              AppRoutes.invoiceDetail,
                              arguments: <String, dynamic>{
                                'invoiceId': result.id,
                              },
                            );
                          } else {
                            Get.toNamed(
                              AppRoutes.clientForm,
                              arguments: <String, dynamic>{
                                'clientId': result.id,
                              },
                            );
                          }
                        },
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
