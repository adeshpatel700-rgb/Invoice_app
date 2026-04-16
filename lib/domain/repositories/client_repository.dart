import '../entities/client_entity.dart';

abstract class ClientRepository {
  Future<List<ClientEntity>> getClients();
  Future<List<ClientEntity>> searchClients(String query);
  Future<ClientEntity?> getClientById(String id);
  Future<void> upsertClient(ClientEntity client);
  Future<void> deleteClient(String id);
}
