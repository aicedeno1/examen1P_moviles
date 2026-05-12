import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaFormularios {
  static final InputDecorationTheme camposTexto = InputDecorationTheme(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    labelStyle: const TextStyle(
      color: ColoresApp.textoOscuro,
      fontWeight: FontWeight.w500,
    ),
    hintStyle: TextStyle(
      color: Colors.grey[600],
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColoresApp.primario),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: Colors.grey[400]!),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColoresApp.primario, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColoresApp.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColoresApp.error, width: 2),
    ),
    filled: true,
    fillColor: Colors.white,
  );
}
