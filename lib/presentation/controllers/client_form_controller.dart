import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/client_entity.dart';
import '../../domain/use_cases/client_use_cases.dart';

class ClientFormController extends GetxController {
  ClientFormController(this._clientUseCases);

  final ClientUseCases _clientUseCases;
  final Uuid _uuid = const Uuid();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController gstinController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool isEditMode = false.obs;
  String? _clientId;

  @override
  void onInit() {
    super.onInit();
    _loadForEdit();
  }

  Future<void> _loadForEdit() async {
    final dynamic args = Get.arguments;
    final String? id = args is Map ? args['clientId'] as String? : null;
    if (id == null) {
      return;
    }
    _clientId = id;
    isEditMode.value = true;
    isLoading.value = true;

    final ClientEntity? client = await _clientUseCases.getClientById(id);
    if (client != null) {
      nameController.text = client.name;
      emailController.text = client.email;
      phoneController.text = client.phone;
      addressController.text = client.address;
      gstinController.text = client.gstin;
    }
    isLoading.value = false;
  }

  Future<void> saveClient() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isLoading.value = true;
      final String id = _clientId ?? _uuid.v4();
      final ClientEntity client = ClientEntity(
        id: id,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        gstin: gstinController.text.trim(),
        createdAt: DateTime.now(),
      );
      await _clientUseCases.upsertClient(client);
      Get.back(result: true);
      Get.snackbar(
        'Success',
        isEditMode.value ? 'Client updated' : 'Client created',
      );
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    gstinController.dispose();
    super.onClose();
  }
}
