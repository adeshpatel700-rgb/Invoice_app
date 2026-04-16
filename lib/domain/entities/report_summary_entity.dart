class RevenuePointEntity {
  const RevenuePointEntity({
    required this.monthKey,
    required this.monthLabel,
    required this.revenue,
  });

  final String monthKey;
  final String monthLabel;
  final double revenue;
}

class TopClientEntity {
  const TopClientEntity({required this.clientName, required this.totalBilled});

  final String clientName;
  final double totalBilled;
}

class ReportSummaryEntity {
  const ReportSummaryEntity({
    required this.monthlyRevenue,
    required this.topClients,
    required this.outstandingAmount,
  });

  final List<RevenuePointEntity> monthlyRevenue;
  final List<TopClientEntity> topClients;
  final double outstandingAmount;
}
