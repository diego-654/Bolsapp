/// Clase que representa el resultado de los cálculos para una orden.
class OrdenResultadoService {
  /// Monto total de la orden (cantidad * precio final).
  final double montoTotal;

  /// Comisión del broker, calculada como 0.0025 * cantidad, con un mínimo de 4.95.
  final double comisionBroker;

  /// Comisión SAB, calculada como 0.005 * montoTotal, con un mínimo de 2.5.
  final double comisionSAB;

  /// Impuesto General a las Ventas (18% de la comisión SAB).
  final double igv;

  /// Suma de todas las comisiones aplicadas.
  final double totalComisiones;

  /// Importe final de la orden:
  /// - Para compra: montoTotal + totalComisiones.
  /// - Para venta: montoTotal - totalComisiones.
  final double importe;

  /// Crea una instancia de [OrdenResultadoService] con los valores calculados.
  OrdenResultadoService({
    required this.montoTotal,
    required this.comisionBroker,
    required this.comisionSAB,
    required this.igv,
    required this.totalComisiones,
    required this.importe,
  });
}

/// Servicio encargado de calcular los valores de comisiones para órdenes de compra y venta.
class CalculoService {
  /// Calcula los valores para una orden de compra.
  ///
  /// [cantidad]: Número de unidades de la orden.
  /// [precio]: Precio base de la orden.
  /// [refPrice]: Precio de referencia, que se usará si [tipoOrden] es "1".
  /// [tipoOrden]: Tipo de orden. Si es "1", se utiliza [refPrice] como precio final;
  /// de lo contrario, se utiliza [precio].
  ///
  /// Retorna un objeto [OrdenResultadoService] con los cálculos realizados.
  OrdenResultadoService calcularOrdenCompra(
      double cantidad, double precio, double refPrice, String tipoOrden) {
    // Determina el precio final según el tipo de orden.
    double precioFinal = (tipoOrden == "1") ? refPrice : precio;
    double montoTotal = cantidad * precioFinal;

    // Cálculo de la comisión del broker (0.0025 * cantidad) con mínimo 4.95.
    double comisionBroker = 0.0025 * cantidad;
    if (comisionBroker < 4.95) {
      comisionBroker = 4.95;
    }

    // Cálculo de la comisión SAB (0.005 * montoTotal) con mínimo 2.5.
    double comisionSAB = montoTotal * 0.005;
    if (comisionSAB < 2.5) {
      comisionSAB = 2.5;
    }

    // IGV calculado sobre la comisión SAB.
    double igv = comisionSAB * 0.18;

    // Suma de todas las comisiones.
    double totalComisiones = comisionBroker + comisionSAB + igv;

    // Importe final para la compra.
    double importe = montoTotal + totalComisiones;

    return OrdenResultadoService(
      montoTotal: montoTotal,
      comisionBroker: comisionBroker,
      comisionSAB: comisionSAB,
      igv: igv,
      totalComisiones: totalComisiones,
      importe: importe,
    );
  }

  /// Calcula los valores para una orden de venta.
  ///
  /// [cantidad]: Número de unidades de la orden.
  /// [precio]: Precio base de la orden.
  /// [refPrice]: Precio de referencia, que se usará si [tipoOrden] es "1".
  /// [tipoOrden]: Tipo de orden. Si es "1", se utiliza [refPrice] como precio final;
  /// de lo contrario, se utiliza [precio].
  ///
  /// Retorna un objeto [OrdenResultadoService] con los cálculos realizados.
  OrdenResultadoService calcularOrdenVenta(
      double cantidad, double precio, double refPrice, String tipoOrden) {
    // Determina el precio final según el tipo de orden.
    double precioFinal = (tipoOrden == "1") ? refPrice : precio;
    double montoTotal = cantidad * precioFinal;

    // Cálculo de la comisión del broker (0.0025 * cantidad) con mínimo 4.95.
    double comisionBroker = 0.0025 * cantidad;
    if (comisionBroker < 4.95) {
      comisionBroker = 4.95;
    }

    // Comisión SEC es un porcentaje del monto total.
    double comisionSEC = montoTotal * 0.0000278;

    // Comisión TAF se calcula como 0.000166 * cantidad, con un mínimo de 0.01.
    double comisionTAF = 0.000166 * cantidad;
    if (comisionTAF < 0.01) {
      comisionTAF = 0.01;
    }

    // Cálculo de la comisión SAB (0.005 * montoTotal) con mínimo 2.5.
    double comisionSAB = montoTotal * 0.005;
    if (comisionSAB < 2.5) {
      comisionSAB = 2.5;
    }

    // IGV calculado sobre la comisión SAB.
    double igv = comisionSAB * 0.18;

    // Suma de todas las comisiones, incluyendo SEC y TAF.
    double totalComisiones =
        comisionBroker + comisionSAB + igv + comisionSEC + comisionTAF;

    // Importe final para la venta.
    double importe = montoTotal - totalComisiones;

    return OrdenResultadoService(
      montoTotal: montoTotal,
      comisionBroker: comisionBroker,
      comisionSAB: comisionSAB,
      igv: igv,
      totalComisiones: totalComisiones,
      importe: importe,
    );
  }
}