import 'package:flutter/material.dart';

class BotonPrincipal extends StatelessWidget {
  final VoidCallback onPressed;
  final String texto;
  final IconData icon;

  const BotonPrincipal({
    required this.onPressed,
    required this.texto,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(texto),
      ),
    );
  }
}
