class AcreedorResponse {
  final bool success;
  final int coderror;
  final List<Acreedor>? data;
  final String? msg;

  AcreedorResponse({
    required this.success,
    required this.coderror,
    this.data,
    this.msg,
  });

  factory AcreedorResponse.fromJson(Map<String, dynamic> json) =>
      AcreedorResponse(
        success: json["success"],
        coderror: json["coderror"],
        data: json["data"] == null
            ? []
            : List<Acreedor>.from(
                json["data"]!.map((x) => Acreedor.fromJson(x))),
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "coderror": coderror,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "msg": msg,
      };
}

class Acreedor {
  final String nombre;
  final String nemonico;
  final String fechaEjecucion;
  final String fechaVencimiento;
  final String valorActual;
  final String valorCompra;
  final String cantidadAcciones;
  final String valorNegociacion;
  final String valorVencimiento;
  final String polizaVentaPlazo;
  final String polizaCompraContado;
  final String tem;

  Acreedor({
    required this.nombre,
    required this.nemonico,
    required this.fechaEjecucion,
    required this.fechaVencimiento,
    required this.valorActual,
    required this.valorCompra,
    required this.cantidadAcciones,
    required this.valorNegociacion,
    required this.valorVencimiento,
    required this.polizaVentaPlazo,
    required this.polizaCompraContado,
    required this.tem,
  });

  factory Acreedor.fromJson(Map<String, dynamic> json) => Acreedor(
        nombre: json["nombre"],
        nemonico: json["nemonico"],
        fechaEjecucion: json["fecha_ejecucion"],
        fechaVencimiento: json["fecha_vencimiento"],
        valorActual: json["valor_actual"],
        valorCompra: json["valor_compra"],
        cantidadAcciones: json["cantidad_acciones"],
        valorNegociacion: json["valor_negociacion"],
        valorVencimiento: json["valor_vencimiento"],
        polizaVentaPlazo: json["poliza_venta_plazo"],
        polizaCompraContado: json["poliza_compra_contado"],
        tem: json["tem"],
      );

  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "nemonico": nemonico,
        "fecha_ejecucion": fechaEjecucion,
        "fecha_vencimiento": fechaVencimiento,
        "valor_actual": valorActual,
        "valor_compra": valorCompra,
        "cantidad_acciones": cantidadAcciones,
        "valor_negociacion": valorNegociacion,
        "valor_vencimiento": valorVencimiento,
        "poliza_venta_plazo": polizaVentaPlazo,
        "poliza_compra_contado": polizaCompraContado,
        "tem": tem,
      };
}
