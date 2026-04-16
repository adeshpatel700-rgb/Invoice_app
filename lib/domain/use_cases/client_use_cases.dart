import '../entities/client_entity.dart';
import '../repositories/client_repository.dart';

class ClientUseCases {
  ClientUseCases(this._clientRepository);

  final ClientRepository _clientRepository;

  Future<List<ClientEntity>> getClients() => _clientRepository.getClients();

  Future<List<ClientEntity>> searchClients(String query) =>
      _clientRepository.searchClients(query);

  Future<ClientEntity?> getClientById(String id) =>
      _clientRepository.getClientById(id);

  Future<void> upsertClient(ClientEntity client) =>
      _clientRepository.upsertClient(client);

  Future<void> deleteClient(String id) => _clientRepository.deleteClient(id);
}
