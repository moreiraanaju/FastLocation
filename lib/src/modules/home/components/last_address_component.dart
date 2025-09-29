import 'package:flutter/material.dart';
import '../model/model.dart';

//classe para definir componente do último endereço consultado
class LastAddressComponent extends StatelessWidget {
  final AddressModel? address;

  const LastAddressComponent({super.key, this.address});

  @override
  Widget build(BuildContext context) {
    if (address == null) {
      return const Text("Nenhum endereço consultado ainda");
    }
    return Card(
      child: ListTile(
        title: Text(address!.logradouro),
        subtitle: Text("${address!.bairro} - ${address!.localidade}/${address!.uf}"),
      ),
    );
  }
}
