import '../../domain/entities/client_entity.dart';
import '../../domain/repositories/client_repository.dart';
import '../models/client_model.dart';
import '../services/hive_storage_service.dart';

class ClientRepositoryImpl implements ClientRepository {
  ClientRepositoryImpl(this._storageService);

  final HiveStorageService _storageService;

  @override
  Future<void> deleteClient(String id) async {
    try {
      await _storageService.clientsBox.delete(id);
    } catch (error) {
      throw Exception('Failed to delete client: $error');
    }
  }

  @override
  Future<ClientEntity?> getClientById(String id) async {
    try {
      final ClientModel? model = _storageService.clientsBox.get(id);
      return model?.toEntity();
    } catch (error) {
      throw Exception('Failed to fetch client: $error');
    }
  }

  @override
  Future<List<ClientEntity>> getClients() async {
    try {
      final List<ClientModel> models = _getAllClients();
      models.sort(
        (ClientModel a, ClientModel b) => b.createdAt.compareTo(a.createdAt),
      );
      return models.map((ClientModel model) => model.toEntity()).toList();
    } catch (error) {
      throw Exception('Failed to fetch clients: $error');
    }
  }

  @override
  Future<List<ClientEntity>> searchClients(String query) async {
    try {
      final String q = query.trim().toLowerCase();
      final List<ClientModel> models = _getAllClients();
      final List<ClientEntity> filtered = models
          .where(
            (ClientModel model) =>
                model.name.toLowerCase().contains(q) ||
                model.email.toLowerCase().contains(q) ||
                model.phone.toLowerCase().contains(q),
          )
          .map((ClientModel model) => model.toEntity())
          .toList();
      return filtered;
    } catch (error) {
      throw Exception('Failed to search clients: $error');
    }
  }

  @override
  Future<void> upsertClient(ClientEntity client) async {
    try {
      await _storageService.clientsBox.put(
        client.id,
        ClientModel.fromEntity(client),
      );
    } catch (error) {
      throw Exception('Failed to save client: $error');
    }
  }

  List<ClientModel> _getAllClients() {
    final List<dynamic> keys = _storageService.clientsBox.keys.toList();
    final List<ClientModel?> values = keys
        .map((dynamic key) => _storageService.clientsBox.get(key))
        .toList();
    return values.whereType<ClientModel>().toList();
  }
}
