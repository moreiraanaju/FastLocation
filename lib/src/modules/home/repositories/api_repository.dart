import 'package:fast_location/src/http/http_client.dart';
import '../model/model.dart';

class ApiRepository {
  final HttpClient _http = HttpClient();

  Future<AddressModel> getAddressByCep(String cep) async {
    try {
      final response = await _http.dio.get("$cep/json/");

      if (response.statusCode == 200 && response.data != null) {
        return AddressModel.fromJson(response.data);
      } else {
        throw Exception("Erro ao buscar CEP: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Falha ao buscar endereço: $e");
    }
  }
}
