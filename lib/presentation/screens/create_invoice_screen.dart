import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/extensions/format_extensions.dart';
import '../../core/utils/layout_utils.dart';
import '../../core/validators/app_validators.dart';
import '../controllers/create_invoice_controller.dart';
import '../widgets/line_item_row.dart';

class CreateInvoiceScreen extends GetView<CreateInvoiceController> {
  const CreateInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.createInvoice)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return _CreateInvoiceBody(controller: controller);
      }),
    );
  }
}

// Extract body into a separate StatelessWidget to isolate Obx scope
class _CreateInvoiceBody extends StatelessWidget {
  const _CreateInvoiceBody({required this.controller});

  final CreateInvoiceController controller;

  @override
  Widget build(BuildContext context) {
    final bool isTablet = LayoutUtils.isTablet(context);
    final double padding = LayoutUtils.pagePadding(context);

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Form(
        key: controller.formKey,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final Widget leftSection = _buildPrimarySection(context);
            final Widget rightSection = _buildSummarySection(context);

            return ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.all(padding),
              children: <Widget>[
                if (isTablet)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(flex: 2, child: leftSection),
                      const SizedBox(width: AppConstants.spacing16),
                      Expanded(child: rightSection),
                    ],
                  )
                else ...<Widget>[
                  leftSection,
                  const SizedBox(height: AppConstants.spacing16),
                  rightSection,
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPrimarySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Obx(
          () => DropdownButtonFormField<String>(
            // ignore: deprecated_member_use
            value: controller.selectedClient.value?.id,
            decoration: const InputDecoration(labelText: 'Select Client'),
            items: controller.clients
                .map(
                  (client) => DropdownMenuItem<String>(
                    value: client.id,
                    child: Text(client.name),
                  ),
                )
                .toList(),
            onChanged: (String? value) {
              if (value != null) {
                controller.selectClient(value);
              }
            },
            validator: (String? value) =>
                value == null ? AppStrings.formRequired : null,
          ),
        ),
        const SizedBox(height: AppConstants.spacing16),
        Text(
          AppStrings.lineItems,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppConstants.spacing8),
        Obx(
          () => Column(
            children: List<Widget>.generate(controller.lineItems.length, (
              int index,
            ) {
              final item = controller.lineItems[index];
              return LineItemRow(
                index: index,
                item: item,
                onRemove: () => controller.removeLineItem(index),
              );
            }),
          ),
        ),
        const SizedBox(height: AppConstants.spacing8),
        ElevatedButton.icon(
          onPressed: controller.addLineItem,
          icon: const Icon(Icons.add),
          label: const Text(AppStrings.addLineItem),
        ),
        const SizedBox(height: AppConstants.spacing16),
        TextFormField(
          controller: controller.discountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: AppValidators.percentage,
          decoration: const InputDecoration(
            labelText: AppStrings.discountPercent,
          ),
        ),
        const SizedBox(height: AppConstants.spacing12),
        TextFormField(
          controller: controller.taxController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: AppValidators.percentage,
          decoration: const InputDecoration(labelText: AppStrings.taxPercent),
        ),
        const SizedBox(height: AppConstants.spacing12),
        Obx(
          () => SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: const Text('Interstate (IGST)'),
            value: controller.isInterstate.value,
            onChanged: controller.toggleInterstate,
          ),
        ),
        const SizedBox(height: AppConstants.spacing12),
        Obx(
          () => ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(AppStrings.dueDate),
            subtitle: Text(controller.dueDate.value.toAppDate()),
            trailing: const Icon(Icons.calendar_month),
            onTap: () async {
              final DateTime now = DateTime.now();
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: controller.dueDate.value,
                firstDate: now,
                lastDate: now.add(const Duration(days: 3650)),
              );
              if (picked != null) {
                controller.setDueDate(picked);
              }
            },
          ),
        ),
        const SizedBox(height: AppConstants.spacing12),
        TextFormField(
          controller: controller.notesController,
          minLines: 2,
          maxLines: 4,
          decoration: const InputDecoration(labelText: AppStrings.notes),
        ),
      ],
    );
  }

  Widget _buildSummarySection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing16),
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Summary', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppConstants.spacing12),
              _row(
                AppStrings.subtotal,
                controller.subtotal.value.toCurrency(controller.currency.value),
              ),
              _row(
                'Discount',
                '-${(controller.subtotal.value * ((double.tryParse(controller.discountController.text) ?? 0) / 100)).toCurrency(controller.currency.value)}',
              ),
              _row(
                AppStrings.tax,
                controller.taxAmount.value.toCurrency(
                  controller.currency.value,
                ),
              ),
              _row(
                AppStrings.grandTotal,
                controller.total.value.toCurrency(controller.currency.value),
                bold: true,
              ),
              const SizedBox(height: AppConstants.spacing16),
              ElevatedButton(
                onPressed: controller.isSaving.value
                    ? null
                    : controller.saveAsUnpaid,
                child: const Text(AppStrings.saveAsUnpaid),
              ),
              const SizedBox(height: AppConstants.spacing8),
              ElevatedButton(
                onPressed: controller.isSaving.value
                    ? null
                    : controller.saveAsPaid,
                child: const Text(AppStrings.saveAsPaid),
              ),
              const SizedBox(height: AppConstants.spacing8),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppConstants.buttonHeight),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusButton,
                    ),
                  ),
                ),
                onPressed: controller.isSaving.value
                    ? null
                    : controller.saveAsDraft,
                child: const Text(AppStrings.saveAsDraft),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(label),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
