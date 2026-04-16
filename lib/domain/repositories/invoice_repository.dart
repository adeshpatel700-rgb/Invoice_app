import '../entities/invoice_entity.dart';

abstract class InvoiceRepository {
  Future<List<InvoiceEntity>> getInvoices();
  Future<InvoiceEntity?> getInvoiceById(String id);
  Future<List<InvoiceEntity>> searchInvoices(String query);
  Future<String> nextInvoiceNumber();
  Future<void> upsertInvoice(InvoiceEntity invoice);
  Future<void> updateStatus(String invoiceId, InvoiceStatusEntity status);
  Future<void> deleteInvoice(String id);
}
