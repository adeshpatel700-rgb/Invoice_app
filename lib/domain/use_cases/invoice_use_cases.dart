import '../entities/invoice_entity.dart';
import '../repositories/invoice_repository.dart';

class InvoiceUseCases {
  InvoiceUseCases(this._invoiceRepository);

  final InvoiceRepository _invoiceRepository;

  Future<List<InvoiceEntity>> getInvoices() => _invoiceRepository.getInvoices();

  Future<InvoiceEntity?> getInvoiceById(String id) =>
      _invoiceRepository.getInvoiceById(id);

  Future<List<InvoiceEntity>> searchInvoices(String query) =>
      _invoiceRepository.searchInvoices(query);

  Future<String> nextInvoiceNumber() => _invoiceRepository.nextInvoiceNumber();

  Future<void> upsertInvoice(InvoiceEntity invoice) =>
      _invoiceRepository.upsertInvoice(invoice);

  Future<void> updateStatus(String invoiceId, InvoiceStatusEntity status) =>
      _invoiceRepository.updateStatus(invoiceId, status);

  Future<void> deleteInvoice(String id) => _invoiceRepository.deleteInvoice(id);
}
