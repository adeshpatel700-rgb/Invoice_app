import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/validators/app_validators.dart';
import '../controllers/create_invoice_controller.dart';

class LineItemRow extends StatelessWidget {
  const LineItemRow({
    super.key,
    required this.index,
    required this.item,
    required this.onRemove,
  });

  final int index;
  final LineItemInput item;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacing12),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing12),
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  'Item ${index + 1}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(
                  onPressed: onRemove,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            TextFormField(
              controller: item.descriptionController,
              validator: AppValidators.required,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: AppConstants.spacing8),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextFormField(
                    controller: item.quantityController,
                    validator: AppValidators.number,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Quantity'),
                  ),
                ),
                const SizedBox(width: AppConstants.spacing8),
                Expanded(
                  child: TextFormField(
                    controller: item.rateController,
                    validator: AppValidators.number,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Rate'),
                  ),
                ),
                const SizedBox(width: AppConstants.spacing8),
                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: item.rateController,
                    builder: (_, __, ___) =>
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: item.quantityController,
                          builder: (_, __, ___) => Container(
                            height: AppConstants.inputHeight,
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.spacing12,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                AppConstants.radiusInput,
                              ),
                              border: Border.all(color: AppColors.divider),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                const Text(
                                  'Amount',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  '₹${item.amount.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
