import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';

class AppShimmerList extends StatelessWidget {
  const AppShimmerList({
    super.key,
    this.itemCount = AppConstants.shimmerItemCount,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: Colors.white,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.spacing16),
        itemCount: itemCount,
        itemBuilder: (_, __) => Container(
          margin: const EdgeInsets.only(bottom: AppConstants.spacing12),
          padding: const EdgeInsets.all(AppConstants.spacing16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppConstants.radiusCard),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[_bar(120, 14), _bar(60, 24, radius: 999)],
              ),
              const SizedBox(height: AppConstants.spacing10),
              _bar(180, 12),
              const SizedBox(height: AppConstants.spacing6),
              _bar(120, 12),
              const SizedBox(height: AppConstants.spacing10),
              _bar(80, 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bar(double width, double height, {double radius = 6}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
