import '../models/servicio_lavado_modelo.dart';

class LavadoControlador {
  // Precios base por tipo de vehículo y lavado
  static const Map<String, Map<String, double>> precios = {
    'Auto': {
      'Básico': 15.0,
      'Completo': 25.0,
      'Premium': 40.0,
    },
    'Camioneta': {
      'Básico': 20.0,
      'Completo': 30.0,
      'Premium': 50.0,
    },
    'Moto': {
      'Básico': 10.0,
      'Completo': 18.0,
      'Premium': 30.0,
    },
  };

  // Precios adicionales
  static const Map<String, double> serviciosAdicionales = {
    'Ninguno': 0.0,
    'Encerado': 15.0,
    'Aspirado': 10.0,
  };

  const LavadoControlador();

  // VALIDAR CAMPOS
  String validar(
    String nombre,
    String tipoVehiculo,
    String tipoLavado,
  ) {
    if (nombre.trim().isEmpty) {
      return 'Ingrese el nombre del cliente';
    }

    if (tipoVehiculo.isEmpty) {
      return 'Seleccione tipo de vehículo';
    }

    if (tipoLavado.isEmpty) {
      return 'Seleccione tipo de lavado';
    }

    return 'OK';
  }

  // OBTENER PRECIO BASE
  double obtenerPrecioBase(String tipoVehiculo, String tipoLavado) {
    return precios[tipoVehiculo]?[tipoLavado] ?? 0.0;
  }

  // OBTENER VALOR ADICIONAL
  double obtenerValorAdicional(String servicioAdicional) {
    return serviciosAdicionales[servicioAdicional] ?? 0.0;
  }

  // CALCULAR SUBTOTAL
  double calcularSubtotal(double precioBase, double valorAdicional) {
    return precioBase + valorAdicional;
  }

  // CALCULAR IVA (15%)
  double calcularIva(double subtotal) {
    return subtotal * 0.15;
  }

  // CALCULAR TOTAL
  double calcularTotal(double subtotal, double iva) {
    return subtotal + iva;
  }

  // CREAR OBJETO DE SERVICIO
  ServicioLavadoModelo crearServicio(
    String nombreCliente,
    String tipoVehiculo,
    String tipoLavado,
    String servicioAdicional,
  ) {
    final precioBase = obtenerPrecioBase(tipoVehiculo, tipoLavado);
    final valorAdicional = obtenerValorAdicional(servicioAdicional);
    final subtotal = calcularSubtotal(precioBase, valorAdicional);
    final iva = calcularIva(subtotal);
    final total = calcularTotal(subtotal, iva);

    return ServicioLavadoModelo(
      nombreCliente: nombreCliente,
      tipoVehiculo: tipoVehiculo,
      tipoLavado: tipoLavado,
      servicioAdicional: servicioAdicional,
      precioBase: precioBase,
      valorAdicional: valorAdicional,
      subtotal: subtotal,
      iva: iva,
      total: total,
    );
  }
}
