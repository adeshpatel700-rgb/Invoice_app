import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../domain/entities/client_entity.dart';
import '../../domain/use_cases/client_use_cases.dart';
import '../../routes/app_routes.dart';
import 'nav_controller.dart';

class ClientsController extends GetxController {
  ClientsController(this._clientUseCases);

  final ClientUseCases _clientUseCases;

  final TextEditingController searchController = TextEditingController();

  final RxBool isLoading = true.obs;
  final RxList<ClientEntity> clients = <ClientEntity>[].obs;
  final RxList<ClientEntity> visibleClients = <ClientEntity>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadClients();
  }

  @override
  void onReady() {
    super.onReady();
    Get.find<NavController>().syncWithRoute(AppRoutes.clients);
  }

  Future<void> loadClients() async {
    try {
      isLoading.value = true;
      clients.assignAll(await _clientUseCases.getClients());
      visibleClients.assignAll(clients);
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void search(String value) {
    final String query = value.trim().toLowerCase();
    if (query.isEmpty) {
      visibleClients.assignAll(clients);
      return;
    }
    visibleClients.assignAll(
      clients.where(
        (ClientEntity c) =>
            c.name.toLowerCase().contains(query) ||
            c.email.toLowerCase().contains(query) ||
            c.phone.toLowerCase().contains(query),
      ),
    );
  }

  Future<void> deleteClient(String id) async {
    await _clientUseCases.deleteClient(id);
    await loadClients();
  }

  void addClient() {
    Get.toNamed(AppRoutes.clientForm);
  }

  void editClient(String id) {
    Get.toNamed(
      AppRoutes.clientForm,
      arguments: <String, dynamic>{'clientId': id},
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
