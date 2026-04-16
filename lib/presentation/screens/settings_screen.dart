import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/validators/app_validators.dart';
import '../../routes/app_routes.dart';
import '../controllers/settings_controller.dart';
import '../widgets/app_bottom_nav.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settings),
        actions: <Widget>[
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.taxConfig),
            icon: const Icon(Icons.percent),
          ),
        ],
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
                Obx(
                  () => GestureDetector(
                    onTap: controller.pickLogo,
                    child: Container(
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusCard,
                        ),
                        border: Border.all(
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                      child: controller.logoPath.value.isEmpty
                          ? const Center(child: Text('Tap to upload logo'))
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppConstants.radiusCard,
                              ),
                              child: Image.file(
                                File(controller.logoPath.value),
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.businessNameController,
                  validator: AppValidators.required,
                  decoration: const InputDecoration(
                    labelText: AppStrings.businessName,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.taglineController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.tagline,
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
                  controller: controller.phoneController,
                  validator: AppValidators.phone,
                  decoration: const InputDecoration(
                    labelText: AppStrings.phone,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.emailController,
                  validator: AppValidators.email,
                  decoration: const InputDecoration(
                    labelText: AppStrings.email,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.gstinController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.gstin,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.currencyController,
                  validator: AppValidators.required,
                  decoration: const InputDecoration(
                    labelText: AppStrings.defaultCurrency,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.taxPercentController,
                  validator: AppValidators.percentage,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: AppStrings.defaultTaxPercent,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.paymentTermsController,
                  validator: AppValidators.required,
                  minLines: 2,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: AppStrings.defaultPaymentTerms,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing12),
                TextFormField(
                  controller: controller.bankDetailsController,
                  validator: AppValidators.required,
                  minLines: 2,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: AppStrings.bankDetails,
                  ),
                ),
                const SizedBox(height: AppConstants.spacing24),
                Obx(
                  () => ElevatedButton(
                    onPressed: controller.isSaving.value
                        ? null
                        : controller.saveSettings,
                    child: Text(
                      controller.isSaving.value ? 'Saving...' : AppStrings.save,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
