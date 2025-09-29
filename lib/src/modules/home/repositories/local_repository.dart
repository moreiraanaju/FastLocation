import '../model/model.dart';

class LocalRepository {
  final List<AddressModel> _history = [];

  Future<void> saveAddress(AddressModel address) async {
    _history.add(address);
  }

  Future<List<AddressModel>> getHistory() async {
    return _history;
  }
}
