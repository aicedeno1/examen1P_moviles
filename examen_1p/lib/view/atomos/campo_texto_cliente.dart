import 'package:flutter/material.dart';

class CampoTextoCliente extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const CampoTextoCliente({
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.person),
      ),
    );
  }
}
