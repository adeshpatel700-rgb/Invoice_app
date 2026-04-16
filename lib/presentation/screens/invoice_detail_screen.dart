import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/extensions/format_extensions.dart';
import '../../domain/entities/invoice_entity.dart';
import '../controllers/invoice_detail_controller.dart';
import '../widgets/status_badge.dart';

class InvoiceDetailScreen extends GetView<InvoiceDetailController> {
  const InvoiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dynamic args = Get.arguments;
    final String? heroSource = args is Map<String, dynamic>
        ? args['heroSource'] as String?
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          final InvoiceEntity? invoice = controller.invoice.value;
          return Text(invoice?.invoiceNumber ?? 'Invoice Detail');
        }),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final InvoiceEntity? invoice = controller.invoice.value;
        if (invoice == null) {
          return const Center(child: Text('Invoice not found'));
        }

        final String? heroTag = heroSource == 'dashboard'
            ? 'dashboard_invoice_${invoice.id}'
            : heroSource == 'list'
            ? 'list_invoice_${invoice.id}'
            : null;

        final Widget invoiceHeaderCard = Card(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      invoice.invoiceNumber,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    StatusBadge(status: invoice.status),
                  ],
                ),
                const SizedBox(height: AppConstants.spacing8),
                _infoRow(
                  Icons.person_outline,
                  'Client',
                  invoice.clientSnapshot['name'] ?? '-',
                  context,
                ),
                const SizedBox(height: AppConstants.spacing6),
                _infoRow(
                  Icons.calendar_today_outlined,
                  'Issued',
                  invoice.issuedDate.toAppDate(),
                  context,
                ),
                const SizedBox(height: AppConstants.spacing6),
                _infoRow(
                  Icons.event_outlined,
                  'Due',
                  invoice.dueDate.toAppDate(),
                  context,
                ),
              ],
            ),
          ),
        );

        return ListView(
          padding: const EdgeInsets.all(AppConstants.spacing16),
          children: <Widget>[
            if (heroTag != null)
              Hero(tag: heroTag, child: invoiceHeaderCard)
            else
              invoiceHeaderCard,
            const SizedBox(height: AppConstants.spacing16),
            Text('Line Items', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppConstants.spacing8),
            Card(
              child: Column(
                children: <Widget>[
                  ...invoice.items.asMap().entries.map((entry) {
                    final int i = entry.key;
                    final item = entry.value;
                    return Column(
                      children: <Widget>[
                        if (i > 0)
                          const Divider(height: 1, indent: 16, endIndent: 16),
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.spacing16,
                            vertical: AppConstants.spacing8,
                          ),
                          title: Text(
                            item.description,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(
                            '${item.quantity.toStringAsFixed(item.quantity.truncateToDouble() == item.quantity ? 0 : 2)} × ₹${item.rate.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          trailing: Text(
                            item.amount.toCurrency(invoice.currency),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacing12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.spacing16),
                child: Column(
                  children: <Widget>[
                    _row(
                      'Subtotal',
                      invoice.subtotal.toCurrency(invoice.currency),
                    ),
                    _row(
                      'Discount (${invoice.discountPercent.toStringAsFixed(2)}%)',
                      '-${(invoice.subtotal * (invoice.discountPercent / 100)).toCurrency(invoice.currency)}',
                    ),
                    if (invoice.isInterstate)
                      _row(
                        'IGST',
                        invoice.taxAmount.toCurrency(invoice.currency),
                      )
                    else ...<Widget>[
                      _row(
                        'CGST',
                        (invoice.taxAmount / 2).toCurrency(invoice.currency),
                      ),
                      _row(
                        'SGST',
                        (invoice.taxAmount / 2).toCurrency(invoice.currency),
                      ),
                    ],
                    const Divider(),
                    _row(
                      'Total',
                      invoice.total.toCurrency(invoice.currency),
                      bold: true,
                    ),
                  ],
                ),
              ),
            ),
            if (invoice.notes.trim().isNotEmpty) ...<Widget>[
              const SizedBox(height: AppConstants.spacing12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spacing16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Notes',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppConstants.spacing8),
                      Text(
                        invoice.notes,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: AppConstants.spacing16),
            Obx(
              () => ElevatedButton.icon(
                onPressed: controller.isLoading.value
                    ? null
                    : controller.toggleStatus,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppConstants.buttonHeight),
                  backgroundColor: invoice.status == InvoiceStatusEntity.paid
                      ? AppColors.warning
                      : AppColors.success,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusButton,
                    ),
                  ),
                ),
                icon: Icon(
                  invoice.status == InvoiceStatusEntity.paid
                      ? Icons.undo
                      : Icons.check_circle_outline,
                ),
                label: Text(
                  invoice.status == InvoiceStatusEntity.paid
                      ? AppStrings.markAsUnpaid
                      : AppStrings.markAsPaid,
                ),
              ),
            ),
            const SizedBox(height: AppConstants.spacing8),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: controller.openPdfPreview,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, AppConstants.buttonHeight),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusButton,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.picture_as_pdf_outlined),
                    label: const Text('Preview'),
                  ),
                ),
                const SizedBox(width: AppConstants.spacing8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: controller.downloadPdf,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, AppConstants.buttonHeight),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusButton,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.download_outlined),
                    label: const Text('Download'),
                  ),
                ),
                const SizedBox(width: AppConstants.spacing8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: controller.sharePdf,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, AppConstants.buttonHeight),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusButton,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.share_outlined),
                    label: const Text('Share'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacing8),
            TextButton.icon(
              onPressed: () async {
                final bool? confirm = await Get.dialog<bool>(
                  AlertDialog(
                    title: const Text('Delete Invoice'),
                    content: const Text(
                      'This action cannot be undone. Delete this invoice?',
                    ),
                    actions: <Widget>[
                      TextButton(
                        onPressed: () => Get.back(result: false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Get.back(result: true),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.error,
                        ),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await controller.deleteInvoice();
                }
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.error,
                minimumSize: const Size.fromHeight(AppConstants.buttonHeight),
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete Invoice'),
            ),
            const SizedBox(height: AppConstants.spacing16),
          ],
        );
      }),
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

  Widget _infoRow(
    IconData icon,
    String label,
    String value,
    BuildContext context,
  ) {
    return Row(
      children: <Widget>[
        Icon(icon, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text('$label: ', style: Theme.of(context).textTheme.bodySmall),
        Expanded(
          child: Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
