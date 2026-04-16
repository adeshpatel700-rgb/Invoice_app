import '../entities/search_result_entity.dart';
import 'client_use_cases.dart';
import 'invoice_use_cases.dart';

class SearchUseCase {
  SearchUseCase(this._clientUseCases, this._invoiceUseCases);

  final ClientUseCases _clientUseCases;
  final InvoiceUseCases _invoiceUseCases;

  Future<List<SearchResultEntity>> search(String query) async {
    if (query.trim().isEmpty) {
      return <SearchResultEntity>[];
    }

    final clientsFuture = _clientUseCases.searchClients(query);
    final invoicesFuture = _invoiceUseCases.searchInvoices(query);

    final results = await Future.wait<dynamic>(<Future<dynamic>>[
      clientsFuture,
      invoicesFuture,
    ]);

    final clientResults = (results[0] as List)
        .map(
          (dynamic c) => SearchResultEntity(
            type: SearchResultType.client,
            id: c.id as String,
            title: c.name as String,
            subtitle: c.email as String,
            trailing: c.phone as String,
          ),
        )
        .toList();

    final invoiceResults = (results[1] as List)
        .map(
          (dynamic i) => SearchResultEntity(
            type: SearchResultType.invoice,
            id: i.id as String,
            title: i.invoiceNumber as String,
            subtitle: i.clientSnapshot['name'] as String? ?? '-',
            trailing: (i.status as dynamic).name as String,
          ),
        )
        .toList();

    return <SearchResultEntity>[...invoiceResults, ...clientResults];
  }
}
