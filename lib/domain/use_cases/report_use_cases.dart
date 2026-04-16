import 'package:intl/intl.dart';

import '../entities/invoice_entity.dart';
import '../entities/report_summary_entity.dart';
import 'invoice_use_cases.dart';

class ReportUseCases {
  ReportUseCases(this._invoiceUseCases);

  final InvoiceUseCases _invoiceUseCases;

  Future<ReportSummaryEntity> getSummary() async {
    final List<InvoiceEntity> invoices = await _invoiceUseCases.getInvoices();

    final Map<String, double> monthlyMap = <String, double>{};
    final Map<String, double> clientTotals = <String, double>{};
    double outstanding = 0;

    for (final InvoiceEntity invoice in invoices) {
      final String monthKey = DateFormat('yyyy-MM').format(invoice.issuedDate);
      monthlyMap[monthKey] = (monthlyMap[monthKey] ?? 0) + invoice.total;

      final String clientName = invoice.clientSnapshot['name'] ?? '-';
      clientTotals[clientName] =
          (clientTotals[clientName] ?? 0) + invoice.total;

      if (invoice.status != InvoiceStatusEntity.paid) {
        outstanding += invoice.total;
      }
    }

    final List<RevenuePointEntity> revenuePoints =
        monthlyMap.entries
            .map(
              (MapEntry<String, double> e) => RevenuePointEntity(
                monthKey: e.key,
                monthLabel: DateFormat(
                  'MMM',
                ).format(DateTime.parse('${e.key}-01')),
                revenue: e.value,
              ),
            )
            .toList()
          ..sort(
            (RevenuePointEntity a, RevenuePointEntity b) =>
                a.monthKey.compareTo(b.monthKey),
          );

    final List<TopClientEntity> topClients =
        clientTotals.entries
            .map(
              (MapEntry<String, double> e) =>
                  TopClientEntity(clientName: e.key, totalBilled: e.value),
            )
            .toList()
          ..sort(
            (TopClientEntity a, TopClientEntity b) =>
                b.totalBilled.compareTo(a.totalBilled),
          );

    return ReportSummaryEntity(
      monthlyRevenue: revenuePoints,
      topClients: topClients.take(5).toList(),
      outstandingAmount: outstanding,
    );
  }
}
