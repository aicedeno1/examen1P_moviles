import 'package:flutter/material.dart';
import '../atomos/etiqueta.dart';

class BloqueNotaVenta extends StatelessWidget {
  final String nombreCliente;
  final String tipoVehiculo;
  final String tipoLavado;
  final String servicioAdicional;
  final double precioBase;
  final double valorAdicional;
  final double subtotal;
  final double iva;
  final double total;

  const BloqueNotaVenta({
    required this.nombreCliente,
    required this.tipoVehiculo,
    required this.tipoLavado,
    required this.servicioAdicional,
    required this.precioBase,
    required this.valorAdicional,
    required this.subtotal,
    required this.iva,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Etiqueta(
            texto: 'NOTA DE VENTA',
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Divider(height: 30, thickness: 2),
        const SizedBox(height: 15),
        // Cliente
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Cliente:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: nombreCliente),
          ],
        ),
        const SizedBox(height: 12),
        // Tipo de vehículo
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Tipo de vehículo:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: tipoVehiculo),
          ],
        ),
        const SizedBox(height: 12),
        // Tipo de lavado
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Tipo de lavado:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: tipoLavado),
          ],
        ),
        const SizedBox(height: 12),
        // Servicio adicional
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Servicio adicional:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: servicioAdicional),
          ],
        ),
        const Divider(height: 30, thickness: 2),
        const SizedBox(height: 15),
        // Desglose de precios
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Precio base:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: '\$${precioBase.toStringAsFixed(2)}'),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Valor adicional:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: '\$${valorAdicional.toStringAsFixed(2)}'),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'Subtotal:',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: '\$${subtotal.toStringAsFixed(2)}'),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'IVA (15%):',
              fontWeight: FontWeight.bold,
            ),
            Etiqueta(texto: '\$${iva.toStringAsFixed(2)}'),
          ],
        ),
        const Divider(height: 30, thickness: 2),
        const SizedBox(height: 15),
        // Total
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Etiqueta(
              texto: 'TOTAL A PAGAR:',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
            Etiqueta(
              texto: '\$${total.toStringAsFixed(2)}',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1565C0),
            ),
          ],
        ),
      ],
    );
  }
}
