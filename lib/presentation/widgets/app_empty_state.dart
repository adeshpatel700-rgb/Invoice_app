import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String ctaLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacing16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: AppConstants.iconSizeXl),
            const SizedBox(height: AppConstants.spacing12),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppConstants.spacing8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppConstants.spacing16),
            FilledButton.tonal(onPressed: onTap, child: Text(ctaLabel)),
          ],
        ),
      ),
    );
  }
}
