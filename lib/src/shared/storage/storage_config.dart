import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

/// Classe responsável por inicializar e configurar o Hive.
/// O Hive será usado para salvar dados localmente (cache, histórico, etc).
class StorageConfig {
  /// Método que inicializa o Hive.
  /// Deve ser chamado no início do app (em `main()`).
  static Future<void> init() async {
    final appDocumentDir = await path_provider.getApplicationDocumentsDirectory();
    Hive.init(appDocumentDir.path);

  }
}