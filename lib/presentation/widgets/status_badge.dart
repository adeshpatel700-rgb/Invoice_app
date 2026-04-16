import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/invoice_entity.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final InvoiceStatusEntity status;

  @override
  Widget build(BuildContext context) {
    Color background;
    Color textColor;
    String label;

    switch (status) {
      case InvoiceStatusEntity.paid:
        background = AppColors.paidBadgeBg;
        textColor = AppColors.paidBadgeText;
        label = 'Paid';
      case InvoiceStatusEntity.unpaid:
        background = AppColors.unpaidBadgeBg;
        textColor = AppColors.unpaidBadgeText;
        label = 'Unpaid';
      case InvoiceStatusEntity.draft:
        background = AppColors.draftBadgeBg;
        textColor = AppColors.draftBadgeText;
        label = 'Draft';
    }

    return Container(
      height: AppConstants.statusBadgeHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacing12,
        vertical: AppConstants.spacing6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
