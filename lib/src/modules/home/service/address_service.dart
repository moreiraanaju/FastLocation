// implementa regras de negócio e obtem dados dos repositorios
// previamente implementados

import '../model/model.dart';
import '../repositories/api_repository.dart';
import '../repositories/local_repository.dart';

class AddressService {
  final ApiRepository _apiRepository = ApiRepository();
  final LocalRepository _localRepository = LocalRepository();

  Future<AddressModel> searchCep(String cep) async {
    final address = await _apiRepository.getAddressByCep(cep);
    await _localRepository.saveAddress(address);
    return address;
  }

  Future<List<AddressModel>> getHistory() async {
    return await _localRepository.getHistory();
  }
}
