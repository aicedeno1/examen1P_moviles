import 'package:flutter/material.dart';
import '../atomos/index.dart';

class FormularioLavado extends StatelessWidget {
  final TextEditingController controllerNombre;
  final String tipoVehiculo;
  final String tipoLavado;
  final String servicioAdicional;
  final Function(String) onVehiculoChanged;
  final Function(String) onLavadoChanged;
  final Function(String) onServicioChanged;
  final VoidCallback onCalcular;
  final VoidCallback onLimpiar;

  const FormularioLavado({
    required this.controllerNombre,
    required this.tipoVehiculo,
    required this.tipoLavado,
    required this.servicioAdicional,
    required this.onVehiculoChanged,
    required this.onLavadoChanged,
    required this.onServicioChanged,
    required this.onCalcular,
    required this.onLimpiar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CampoTextoCliente(
          controller: controllerNombre,
          label: 'Nombre del cliente',
        ),
        const SizedBox(height: 12),
        SelectorVehiculo(
          valor: tipoVehiculo,
          onChanged: (valor) {
            onVehiculoChanged(valor ?? '');
          },
        ),
        const SizedBox(height: 12),
        SelectorLavado(
          valor: tipoLavado,
          onChanged: (valor) {
            onLavadoChanged(valor ?? '');
          },
        ),
        const SizedBox(height: 12),
        SelectorServicioAdicional(
          valor: servicioAdicional,
          onChanged: (valor) {
            onServicioChanged(valor ?? 'Ninguno');
          },
        ),
        const SizedBox(height: 20),
        BotonPrincipal(
          onPressed: onCalcular,
          texto: 'Calcular',
          icon: Icons.calculate,
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onLimpiar,
            icon: const Icon(Icons.delete),
            label: const Text('Limpiar'),
          ),
        ),
      ],
    );
  }
}
