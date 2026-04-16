import '../../core/constants/app_constants.dart';
import '../../domain/entities/invoice_entity.dart';
import '../../domain/repositories/invoice_repository.dart';
import '../models/invoice_model.dart';
import '../services/hive_storage_service.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  InvoiceRepositoryImpl(this._storageService);

  final HiveStorageService _storageService;

  @override
  Future<void> deleteInvoice(String id) async {
    try {
      await _storageService.invoicesBox.delete(id);
    } catch (error) {
      throw Exception('Failed to delete invoice: $error');
    }
  }

  @override
  Future<InvoiceEntity?> getInvoiceById(String id) async {
    try {
      final InvoiceModel? model = _storageService.invoicesBox.get(id);
      return model?.toEntity();
    } catch (error) {
      throw Exception('Failed to fetch invoice: $error');
    }
  }

  @override
  Future<List<InvoiceEntity>> getInvoices() async {
    try {
      final List<InvoiceModel> models = _getAllInvoices();
      models.sort(
        (InvoiceModel a, InvoiceModel b) =>
            b.issuedDate.compareTo(a.issuedDate),
      );
      return models.map((InvoiceModel model) => model.toEntity()).toList();
    } catch (error) {
      throw Exception('Failed to fetch invoices: $error');
    }
  }

  @override
  Future<String> nextInvoiceNumber() async {
    try {
      final dynamic rawCounter = _storageService.metaBox.get(
        AppConstants.invoiceCounterKey,
      );
      final int counter = rawCounter is int ? rawCounter + 1 : 1;
      await _storageService.metaBox.put(
        AppConstants.invoiceCounterKey,
        counter,
      );
      return 'INV-${counter.toString().padLeft(4, '0')}';
    } catch (error) {
      throw Exception('Failed to generate invoice number: $error');
    }
  }

  @override
  Future<List<InvoiceEntity>> searchInvoices(String query) async {
    try {
      final String q = query.trim().toLowerCase();
      final List<InvoiceModel> models = _getAllInvoices();
      return models
          .where(
            (InvoiceModel model) =>
                model.invoiceNumber.toLowerCase().contains(q) ||
                (model.clientSnapshot['name'] ?? '').toLowerCase().contains(q),
          )
          .map((InvoiceModel model) => model.toEntity())
          .toList();
    } catch (error) {
      throw Exception('Failed to search invoices: $error');
    }
  }

  @override
  Future<void> updateStatus(
    String invoiceId,
    InvoiceStatusEntity status,
  ) async {
    try {
      final InvoiceModel? model = _storageService.invoicesBox.get(invoiceId);
      if (model == null) {
        return;
      }
      model.status = _toModelStatus(status);
      await _storageService.invoicesBox.put(invoiceId, model);
    } catch (error) {
      throw Exception('Failed to update invoice status: $error');
    }
  }

  @override
  Future<void> upsertInvoice(InvoiceEntity invoice) async {
    try {
      await _storageService.invoicesBox.put(
        invoice.id,
        InvoiceModel.fromEntity(invoice),
      );
    } catch (error) {
      throw Exception('Failed to save invoice: $error');
    }
  }

  InvoiceStatusModel _toModelStatus(InvoiceStatusEntity status) {
    switch (status) {
      case InvoiceStatusEntity.draft:
        return InvoiceStatusModel.draft;
      case InvoiceStatusEntity.unpaid:
        return InvoiceStatusModel.unpaid;
      case InvoiceStatusEntity.paid:
        return InvoiceStatusModel.paid;
    }
  }

  List<InvoiceModel> _getAllInvoices() {
    final List<dynamic> keys = _storageService.invoicesBox.keys.toList();
    final List<InvoiceModel?> values = keys
        .map((dynamic key) => _storageService.invoicesBox.get(key))
        .toList();
    return values.whereType<InvoiceModel>().toList();
  }
}
