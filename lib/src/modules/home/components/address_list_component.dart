import 'package:flutter/material.dart';
import '../model/model.dart';

// classe para definir componente de lista de endereços consultados
class AddressListComponent extends StatelessWidget {
  final List<AddressModel> addresses;

  const AddressListComponent({super.key, required this.addresses});

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) {
      return const Text("Nenhum histórico encontrado");
    }
    return ListView.builder(
      shrinkWrap: true,
      itemCount: addresses.length,
      itemBuilder: (context, index) {
        final address = addresses[index];
        return ListTile(
          title: Text(address.logradouro),
          subtitle: Text("${address.localidade} - ${address.uf}"),
        );
      },
    );
  }
}
