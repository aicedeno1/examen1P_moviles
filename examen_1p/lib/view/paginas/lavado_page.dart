import 'package:flutter/material.dart';

import '../../controllers/lavado_controlador.dart';
import '../../models/servicio_lavado_modelo.dart';
import '../moleculas/index.dart';
import 'nota_venta_page.dart';

class LavadoPage extends StatefulWidget {
  const LavadoPage({super.key});

  @override
  State<LavadoPage> createState() => _LavadoPageState();
}

class _LavadoPageState extends State<LavadoPage> {
  final LavadoControlador controlador = LavadoControlador();

  final TextEditingController txtNombre = TextEditingController();

  String tipoVehiculo = '';
  String tipoLavado = '';
  String servicioAdicional = 'Ninguno';

  void calcularLavado() {
    // VALIDAR
    final validacion = controlador.validar(
      txtNombre.text,
      tipoVehiculo,
      tipoLavado,
    );

    // SI HAY ERROR
    if (validacion != 'OK') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(validacion),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // CREAR OBJETO
    final servicio = controlador.crearServicio(
      txtNombre.text,
      tipoVehiculo,
      tipoLavado,
      servicioAdicional,
    );

    // NAVEGAR A NOTA DE VENTA
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotaVentaPage(servicio: servicio),
      ),
    );
  }

  void limpiarCampos() {
    txtNombre.clear();
    setState(() {
      tipoVehiculo = '';
      tipoLavado = '';
      servicioAdicional = 'Ninguno';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lavadora de Autos'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 8,
                      color: Colors.black12,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Formulario de Servicio',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    FormularioLavado(
                      controllerNombre: txtNombre,
                      tipoVehiculo: tipoVehiculo,
                      tipoLavado: tipoLavado,
                      servicioAdicional: servicioAdicional,
                      onVehiculoChanged: (valor) {
                        setState(() {
                          tipoVehiculo = valor;
                        });
                      },
                      onLavadoChanged: (valor) {
                        setState(() {
                          tipoLavado = valor;
                        });
                      },
                      onServicioChanged: (valor) {
                        setState(() {
                          servicioAdicional = valor;
                        });
                      },
                      onCalcular: calcularLavado,
                      onLimpiar: limpiarCampos,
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

  @override
  void dispose() {
    txtNombre.dispose();
    super.dispose();
  }
}
