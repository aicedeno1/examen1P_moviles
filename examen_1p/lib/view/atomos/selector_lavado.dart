import 'package:flutter/material.dart';

class SelectorLavado extends StatelessWidget {
  final String valor;
  final Function(String?) onChanged;

  const SelectorLavado({
    required this.valor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valor.isEmpty ? null : valor,
      items: ['Básico', 'Completo', 'Premium']
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Tipo de lavado',
        prefixIcon: const Icon(Icons.cleaning_services),
      ),
    );
  }
}
