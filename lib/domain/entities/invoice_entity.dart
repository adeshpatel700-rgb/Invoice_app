import 'line_item_entity.dart';

enum InvoiceStatusEntity { draft, unpaid, paid }

class InvoiceEntity {
  const InvoiceEntity({
    required this.id,
    required this.invoiceNumber,
    required this.clientId,
    required this.clientSnapshot,
    required this.items,
    required this.subtotal,
    required this.discountPercent,
    required this.taxPercent,
    required this.taxAmount,
    required this.total,
    required this.status,
    required this.issuedDate,
    required this.dueDate,
    required this.notes,
    required this.currency,
    required this.isInterstate,
  });

  final String id;
  final String invoiceNumber;
  final String clientId;
  final Map<String, String> clientSnapshot;
  final List<LineItemEntity> items;
  final double subtotal;
  final double discountPercent;
  final double taxPercent;
  final double taxAmount;
  final double total;
  final InvoiceStatusEntity status;
  final DateTime issuedDate;
  final DateTime dueDate;
  final String notes;
  final String currency;
  final bool isInterstate;
}
