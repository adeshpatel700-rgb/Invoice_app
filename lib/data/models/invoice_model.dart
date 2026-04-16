import 'package:hive/hive.dart';

import '../../domain/entities/invoice_entity.dart';
import 'line_item_model.dart';

part 'invoice_model.g.dart';

@HiveType(typeId: 3)
enum InvoiceStatusModel {
  @HiveField(0)
  draft,
  @HiveField(1)
  unpaid,
  @HiveField(2)
  paid,
}

@HiveType(typeId: 2)
class InvoiceModel extends HiveObject {
  InvoiceModel({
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

  @HiveField(0)
  String id;

  @HiveField(1)
  String invoiceNumber;

  @HiveField(2)
  String clientId;

  @HiveField(3)
  Map<String, String> clientSnapshot;

  @HiveField(4)
  List<LineItemModel> items;

  @HiveField(5)
  double subtotal;

  @HiveField(6)
  double discountPercent;

  @HiveField(7)
  double taxPercent;

  @HiveField(8)
  double taxAmount;

  @HiveField(9)
  double total;

  @HiveField(10)
  InvoiceStatusModel status;

  @HiveField(11)
  DateTime issuedDate;

  @HiveField(12)
  DateTime dueDate;

  @HiveField(13)
  String notes;

  @HiveField(14)
  String currency;

  @HiveField(15)
  bool isInterstate;

  InvoiceEntity toEntity() {
    return InvoiceEntity(
      id: id,
      invoiceNumber: invoiceNumber,
      clientId: clientId,
      clientSnapshot: clientSnapshot,
      items: items.map((LineItemModel item) => item.toEntity()).toList(),
      subtotal: subtotal,
      discountPercent: discountPercent,
      taxPercent: taxPercent,
      taxAmount: taxAmount,
      total: total,
      status: _toEntityStatus(status),
      issuedDate: issuedDate,
      dueDate: dueDate,
      notes: notes,
      currency: currency,
      isInterstate: isInterstate,
    );
  }

  static InvoiceModel fromEntity(InvoiceEntity entity) {
    return InvoiceModel(
      id: entity.id,
      invoiceNumber: entity.invoiceNumber,
      clientId: entity.clientId,
      clientSnapshot: entity.clientSnapshot,
      items: entity.items.map(LineItemModel.fromEntity).toList(),
      subtotal: entity.subtotal,
      discountPercent: entity.discountPercent,
      taxPercent: entity.taxPercent,
      taxAmount: entity.taxAmount,
      total: entity.total,
      status: _fromEntityStatus(entity.status),
      issuedDate: entity.issuedDate,
      dueDate: entity.dueDate,
      notes: entity.notes,
      currency: entity.currency,
      isInterstate: entity.isInterstate,
    );
  }

  static InvoiceStatusEntity _toEntityStatus(InvoiceStatusModel status) {
    switch (status) {
      case InvoiceStatusModel.draft:
        return InvoiceStatusEntity.draft;
      case InvoiceStatusModel.unpaid:
        return InvoiceStatusEntity.unpaid;
      case InvoiceStatusModel.paid:
        return InvoiceStatusEntity.paid;
    }
  }

  static InvoiceStatusModel _fromEntityStatus(InvoiceStatusEntity status) {
    switch (status) {
      case InvoiceStatusEntity.draft:
        return InvoiceStatusModel.draft;
      case InvoiceStatusEntity.unpaid:
        return InvoiceStatusModel.unpaid;
      case InvoiceStatusEntity.paid:
        return InvoiceStatusModel.paid;
    }
  }
}
