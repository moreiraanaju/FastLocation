import 'package:flutter/material.dart';

// classe para definir componente de busca vazia de endereço
class EmptySearchComponent extends StatelessWidget {
  const EmptySearchComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Digite um CEP para iniciar a busca"),
    );
  }
}
