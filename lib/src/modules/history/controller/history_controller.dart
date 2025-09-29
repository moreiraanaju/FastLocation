import 'package:mobx/mobx.dart';
import '../../home/model/model.dart';
import '../../home/repositories/local_repository.dart';

// classe com a dependência mobx para controllar a página e carregar os dados históricos do armazenamento local.

part 'history_controller.g.dart';

class HistoryController = _HistoryControllerBase with _$HistoryController;

abstract class _HistoryControllerBase with Store {
  final LocalRepository _localRepository = LocalRepository();

  @observable
  ObservableList<AddressModel> history = ObservableList();

  @observable
  bool isLoading = false;

  @action
  Future<void> loadHistory() async {
    isLoading = true;
    try {
      final result = await _localRepository.getHistory();
      history = ObservableList.of(result);
    } catch (e) {
      // pode adicionar tratamento de erro se necessário
    } finally {
      isLoading = false;
    }
  }
}
