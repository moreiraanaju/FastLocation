import 'package:dio/dio.dart';

/// Classe responsável por configurar o cliente HTTP (Dio), é a classe que consome a API.
/// Ele será usado para chamadas à API externa (ex: ViaCEP).
class HttpClient {
  late final Dio dio;

  HttpClient() {
    dio = Dio(BaseOptions(
        baseUrl: "https://viacep.com.br/ws/",
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    // Interceptor para logs 
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }
}
