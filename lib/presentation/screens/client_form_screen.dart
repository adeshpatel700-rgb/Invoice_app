import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/validators/app_validators.dart';
import '../controllers/client_form_controller.dart';

class ClientFormScreen extends GetView<ClientFormController> {
  const ClientFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            controller.isEditMode.value
                ? AppStrings.editClient
                : AppStrings.addClient,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          behavior: HitTestBehavior.opaque,
          child: Form(
            key: controller.formKey,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.all(AppConstants.spacing16),
              children: <Widget>[
                TextFormField(
                  controller: controller.nameController,
                  validator: AppValidators.required,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.emailController,
                  validator: AppValidators.email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: AppStrings.email,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.phoneController,
                  validator: AppValidators.phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: AppStrings.phone,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.addressController,
                  validator: AppValidators.required,
                  minLines: 2,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: AppStrings.address,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.gstinController,
                  decoration: const InputDecoration(
                    labelText: '${AppStrings.gstin} (Optional)',
                  ),
                ),
                const SizedBox(height: AppConstants.spacing24),
                ElevatedButton(
                  onPressed: controller.saveClient,
                  child: Obx(
                    () => controller.isLoading.value
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            controller.isEditMode.value
                                ? AppStrings.update
                                : AppStrings.save,
                          ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
