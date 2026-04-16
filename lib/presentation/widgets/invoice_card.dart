import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/format_extensions.dart';
import '../../domain/entities/invoice_entity.dart';
import 'status_badge.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({
    super.key,
    required this.invoice,
    required this.onTap,
    this.heroTag,
  });

  final InvoiceEntity invoice;
  final VoidCallback onTap;
  // Pass explicit unique heroTag to avoid conflicts. Null = no Hero.
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final bool isOverdue = invoice.status != InvoiceStatusEntity.paid &&
        invoice.dueDate.isBefore(DateTime.now());

    final Widget cardContent = Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spacing12),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppConstants.radiusCard),
        onTap: onTap,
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
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.person_outline,
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      invoice.clientSnapshot['name'] ?? '-',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacing4),
              Row(
                children: <Widget>[
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 12,
                    color:
                        isOverdue ? AppColors.error : AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Due ${invoice.dueDate.toAppDate()}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isOverdue ? AppColors.error : null,
                          fontWeight: isOverdue ? FontWeight.w600 : null,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spacing8),
              Text(
                invoice.total.toCurrency(invoice.currency),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                    ),
              ),
            ],
          ),
        ),
      ),
    );

    if (heroTag == null) {
      return cardContent;
    }
    return Hero(tag: heroTag!, child: cardContent);
  }
}
