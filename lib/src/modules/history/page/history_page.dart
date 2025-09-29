import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../controller/history_controller.dart';
import '../../home/components/address_list_component.dart';

// classe com gerenciamento de estado
//  usa o controller previamente criado
//  usar o widget Observer do MobX Flutter, para usar a reatividade na tela;
//  realizar o carregamento automáticos dos dados históricos ao acessar a página.

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final HistoryController controller = HistoryController();

  @override
  void initState() {
    super.initState();
    controller.loadHistory(); // carregamento automático ao acessar a página
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Histórico de Consultas")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Observer(
          builder: (_) {
            if (controller.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.history.isEmpty) {
              return const Center(child: Text("Nenhum histórico encontrado"));
            }

            return AddressListComponent(addresses: controller.history);
          },
        ),
      ),
    );
  }
}
