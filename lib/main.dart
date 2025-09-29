import 'package:flutter/material.dart';
import 'src/shared/colors/app_colors.dart';
import 'src/shared/storage/storage_config.dart';
import 'src/routes/app_routes.dart';
import 'src/modules/initial/page.dart';         // contém SplashScreen
import 'src/modules/home/page/page_home.dart';  // contém HomePage
import 'src/modules/history/page/history_page.dart'; // contém HistoryPage




/// Função principal que inicializa o app.
/// Aqui usamos `async` porque precisamos inicializar o Hive antes de rodar o app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Garante que o Flutter está pronto

  // Inicializa o Hive (armazenamento local)
  await StorageConfig.init();

  runApp(const MyApp());
}

/// Classe raiz do aplicativo.
/// É responsável por definir o MaterialApp e a configuração global do app.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fast Location',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.backgroundPrimary,
        useMaterial3: true,
      ),

      initialRoute: AppRoutes.initial, // Define rota inicial

      routes: {
        AppRoutes.initial: (context) => SplashScreen(),
        AppRoutes.home: (context) => const HomePage(),
        AppRoutes.history: (context) => const HistoryPage(),
      },
    );
  }
}
