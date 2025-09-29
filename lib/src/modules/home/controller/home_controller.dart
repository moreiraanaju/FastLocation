// classe com a dependencia Mobx para controlar a pagina 
// e usar os recursos da classe de services

import 'package:mobx/mobx.dart';
import '../model/model.dart';
import '../service/address_service.dart';

part 'home_controller.g.dart';

class HomeController = _HomeControllerBase with _$HomeController;

abstract class _HomeControllerBase with Store {
  final AddressService _service = AddressService();

  @observable
  AddressModel? currentAddress;

  @observable
  ObservableList<AddressModel> history = ObservableList();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @action
  Future<void> searchCep(String cep) async {
    try {
      isLoading = true;
      errorMessage = null;

      final result = await _service.searchCep(cep);
      currentAddress = result;
      history.add(result);
    } catch (e) {
      errorMessage = "Erro ao buscar CEP: $e";
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> loadHistory() async {
    final result = await _service.getHistory();
    history = ObservableList.of(result);
  }
}
