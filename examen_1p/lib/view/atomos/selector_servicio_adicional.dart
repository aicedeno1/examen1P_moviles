import 'package:flutter/material.dart';

class SelectorServicioAdicional extends StatelessWidget {
  final String valor;
  final Function(String?) onChanged;

  const SelectorServicioAdicional({
    required this.valor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valor.isEmpty ? 'Ninguno' : valor,
      items: ['Ninguno', 'Encerado', 'Aspirado']
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Servicio adicional',
        prefixIcon: const Icon(Icons.add_circle),
      ),
    );
  }
}
