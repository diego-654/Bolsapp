class DeudorResponse {
  final int? coderror;
  final String? msg;
  final bool success;
  final List<ReporteDeuda>? data;

  DeudorResponse({
    this.coderror,
    this.msg,
    required this.success,
    this.data,
  });

  factory DeudorResponse.fromJson(Map<String, dynamic> json) => DeudorResponse(
        coderror: json["coderror"],
        msg: json["msg"],
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<ReporteDeuda>.from(
                json["data"]!.map((x) => ReporteDeuda.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "coderror": coderror,
        "msg": msg,
        "success": success,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ReporteDeuda {
  final String valor;
  final String emisor;
  final String precioVenta;
  final String cantidadAcciones;
  final String valorActual;
  final String valorNegociacion;
  final String valorVencimiento;
  final String fechaEjecucion;
  final String fechaVencimiento;
  final String moneda;
  final String polizaCompraContado;
  final String polizaVentaPlazo;
  final String tasaCobertura;

  ReporteDeuda({
    required this.valor,
    required this.emisor,
    required this.precioVenta,
    required this.cantidadAcciones,
    required this.valorActual,
    required this.valorNegociacion,
    required this.valorVencimiento,
    required this.fechaEjecucion,
    required this.fechaVencimiento,
    required this.moneda,
    required this.polizaCompraContado,
    required this.polizaVentaPlazo,
    required this.tasaCobertura,
  });

  factory ReporteDeuda.fromJson(Map<String, dynamic> json) => ReporteDeuda(
        valor: json["valor"],
        emisor: json["emisor"],
        precioVenta: json["precio_venta"],
        cantidadAcciones: json["cantidad_acciones"],
        valorActual: json["valor_actual"],
        valorNegociacion: json["valor_negociacion"],
        valorVencimiento: json["valor_vencimiento"],
        fechaEjecucion: json["fecha_ejecucion"],
        fechaVencimiento: json["fecha_vencimiento"],
        moneda: json["moneda"],
        polizaCompraContado: json["poliza_compra_contado"],
        polizaVentaPlazo: json["poliza_venta_plazo"],
        tasaCobertura: json["tasa_cobertura"],
      );

  Map<String, dynamic> toJson() => {
        "valor": valor,
        "emisor": emisor,
        "precio_venta": precioVenta,
        "cantidad_acciones": cantidadAcciones,
        "valor_actual": valorActual,
        "valor_negociacion": valorNegociacion,
        "valor_vencimiento": valorVencimiento,
        "fecha_ejecucion": fechaEjecucion,
        "fecha_vencimiento": fechaVencimiento,
        "moneda": moneda,
        "poliza_compra_contado": polizaCompraContado,
        "poliza_venta_plazo": polizaVentaPlazo,
        "tasa_cobertura": tasaCobertura,
      };
}
