import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../controllers/tax_config_controller.dart';

class TaxConfigScreen extends GetView<TaxConfigController> {
  const TaxConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.taxConfig)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(AppConstants.spacing16),
          children: <Widget>[
            Obx(
              () => SwitchListTile.adaptive(
                title: const Text('Interstate / Intrastate'),
                subtitle: Text(
                  controller.isInterstate.value
                      ? 'Interstate — IGST applies'
                      : 'Intrastate — CGST + SGST applies',
                ),
                value: controller.isInterstate.value,
                onChanged: controller.updateInterstate,
                activeThumbColor: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppConstants.spacing16),
            Text('GST Rate', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppConstants.spacing8),
            Obx(
              () => Wrap(
                spacing: AppConstants.spacing8,
                runSpacing: AppConstants.spacing8,
                children: controller.slabs.map((double slab) {
                  final bool isSelected =
                      controller.selectedTaxPercent.value == slab;
                  return ChoiceChip(
                    label: Text('${slab.toStringAsFixed(0)}%'),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    showCheckmark: false,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                    side: BorderSide(
                      color: isSelected ? AppColors.primary : AppColors.divider,
                    ),
                    onSelected: (_) => controller.updateSelectedTax(slab),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: AppConstants.spacing24),
            Obx(
              () => ElevatedButton(
                onPressed:
                    controller.isSaving.value ? null : controller.saveConfig,
                child: Text(
                  controller.isSaving.value ? 'Saving...' : AppStrings.save,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
