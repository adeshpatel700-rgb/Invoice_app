import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/layout_utils.dart';
import '../../domain/entities/client_entity.dart';
import '../controllers/clients_controller.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/app_shimmer_list.dart';
import '../widgets/client_tile.dart';

class ClientListScreen extends GetView<ClientsController> {
  const ClientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double pagePadding = LayoutUtils.pagePadding(context);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.clients)),
      body: Padding(
        padding: EdgeInsets.all(pagePadding),
        child: Column(
          children: <Widget>[
            TextField(
              controller: controller.searchController,
              onChanged: controller.search,
              decoration: const InputDecoration(
                labelText: 'Search clients',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: AppConstants.spacing16),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const AppShimmerList();
                }

                if (controller.visibleClients.isEmpty) {
                  return AppEmptyState(
                    icon: Icons.people_outline,
                    title: AppStrings.noClientsFound,
                    subtitle:
                        'Add client records to generate invoices quickly.',
                    ctaLabel: AppStrings.addClient,
                    onTap: controller.addClient,
                  );
                }

                return RefreshIndicator(
                  onRefresh: controller.loadClients,
                  child: ListView.builder(
                    itemCount: controller.visibleClients.length,
                    itemBuilder: (BuildContext context, int index) {
                      final ClientEntity client =
                          controller.visibleClients[index];
                      return Dismissible(
                        key: ValueKey<String>(client.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.spacing16,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.error,
                            borderRadius: BorderRadius.circular(
                              AppConstants.radiusCard,
                            ),
                          ),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        confirmDismiss: (_) async {
                          await controller.deleteClient(client.id);
                          return false;
                        },
                        child: ClientTile(
                          client: client,
                          onTap: () => controller.editClient(client.id),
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
        onPressed: controller.addClient,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text(AppStrings.addClient),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
