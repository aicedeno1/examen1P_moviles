import 'package:flutter/material.dart';
import 'theme/index.dart';
import 'view/paginas/lavado_page.dart';

void main() {
  runApp(const AplicacionBase());
}

class AplicacionBase extends StatelessWidget {
  const AplicacionBase({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lavadora de Autos',
      theme: TemaGeneral.claro,
      initialRoute: '/',
      routes: {
        '/': (context) => const LavadoPage(),
        '/lavado': (context) => const LavadoPage(),
      },
    );
  }
}
