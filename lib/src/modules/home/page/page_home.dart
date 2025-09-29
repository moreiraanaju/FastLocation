import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';

import '../controller/home_controller.dart';
import '../components/last_address_component.dart';
import '../components/empty_search_component.dart';
import '../components/address_list_component.dart';
import '../../../shared/components/custom_button.dart';
import 'package:fast_location/src/routes/app_routes.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = HomeController();
  final TextEditingController cepController = TextEditingController();

  late List<ReactionDisposer> _disposers;

  @override
  void initState() {
    super.initState();
    controller.loadHistory();

    // Reações automáticas do MobX
    _disposers = [
      reaction<String?>(
        (_) => controller.errorMessage,
        (errorMessage) {
          if (errorMessage != null && errorMessage.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(errorMessage)),
            );
          }
        },
      ),
    ];
  }

  @override
  void dispose() {
    for (final d in _disposers) {
      d();
    }
    cepController.dispose();
    super.dispose();
  }

  void _onSearch() {
    controller.searchCep(cepController.text);
  }

  void _onHistory() {
    Navigator.pushNamed(context, AppRoutes.history);
  }

  void _onRouteLastAddress() {
    if (controller.currentAddress != null) {
      Navigator.pushNamed(
        context,
        AppRoutes.map,
        arguments: controller.currentAddress,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nenhum endereço encontrado para traçar rota")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consulta CEP")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campo de busca
            TextField(
              controller: cepController,
              decoration: const InputDecoration(labelText: "Digite o CEP"),
              keyboardType: TextInputType.number,
              onSubmitted: (_) => _onSearch(),
            ),
            const SizedBox(height: 16),

            // Botões de ação
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomButton(
                    label: "Buscar",
                    onPressed: _onSearch,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: "Histórico",
                    onPressed: _onHistory,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: "Rota Último",
                    onPressed: _onRouteLastAddress,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Resultados
            Observer(
              builder: (_) {
                if (controller.isLoading) {
                  return const CircularProgressIndicator();
                }
                if (controller.currentAddress == null) {
                  return const EmptySearchComponent();
                }
                return LastAddressComponent(address: controller.currentAddress);
              },
            ),

            const SizedBox(height: 24),

            // Histórico de consultas
            Expanded(
              child: Observer(
                builder: (_) {
                  return AddressListComponent(addresses: controller.history);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
