import 'package:flutter/material.dart';

import '../../models/servicio_lavado_modelo.dart';
import '../moleculas/index.dart';

class NotaVentaPage extends StatelessWidget {
  final ServicioLavadoModelo servicio;

  const NotaVentaPage({
    super.key,
    required this.servicio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nota de Venta'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black12,
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BloqueNotaVenta(
                      nombreCliente: servicio.nombreCliente,
                      tipoVehiculo: servicio.tipoVehiculo,
                      tipoLavado: servicio.tipoLavado,
                      servicioAdicional: servicio.servicioAdicional,
                      precioBase: servicio.precioBase,
                      valorAdicional: servicio.valorAdicional,
                      subtotal: servicio.subtotal,
                      iva: servicio.iva,
                      total: servicio.total,
                    ),
                    const SizedBox(height: 25),
                    // Botones de acción
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Volver'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
