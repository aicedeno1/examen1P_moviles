import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaAppbar {
  static const AppBarTheme estilo = AppBarTheme(
    centerTitle: true,
    elevation: 0,
    backgroundColor: ColoresApp.primario,
    foregroundColor: ColoresApp.textoClaro,
    titleTextStyle: TextStyle(
      color: ColoresApp.textoClaro,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  );
}
