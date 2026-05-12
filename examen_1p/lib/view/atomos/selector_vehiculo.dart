import 'package:flutter/material.dart';

class SelectorVehiculo extends StatelessWidget {
  final String valor;
  final Function(String?) onChanged;

  const SelectorVehiculo({
    required this.valor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valor.isEmpty ? null : valor,
      items: ['Auto', 'Camioneta', 'Moto']
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Tipo de vehículo',
        prefixIcon: const Icon(Icons.directions_car),
      ),
    );
  }
}
