class OrdenRentaVariableResponse {
  final List<OrdenRentaVariable>? data;
  final int coderror;
  final bool success;
  final String? msg;

  OrdenRentaVariableResponse({
    this.data,
    required this.coderror,
    required this.success,
    this.msg,
  });

  factory OrdenRentaVariableResponse.fromJson(Map<String, dynamic> json) =>
      OrdenRentaVariableResponse(
        data: json["data"] == null
            ? []
            : List<OrdenRentaVariable>.from(
                json["data"]!.map((x) => OrdenRentaVariable.fromJson(x))),
        coderror: json["coderror"],
        success: json["success"],
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "coderror": coderror,
        "success": success,
        "msg": msg,
      };
}

class OrdenRentaVariable {
  final String nroOrden;
  final String tipoInversion;
  final String fechaRegistro;
  final String fechaVencimiento;
  final String fechaRefrendo;
  final String valor;
  final String emisor;
  final String cantidad;
  final String precio;
  final String moneda;
  final String tipoOperacion;
  final String mercado;
  final String tipoMercado;
  final String situacionOrden;
  final String codigoRefrendo;
  final String refrendado;

  OrdenRentaVariable({
    required this.nroOrden,
    required this.tipoInversion,
    required this.fechaRegistro,
    required this.fechaVencimiento,
    required this.fechaRefrendo,
    required this.valor,
    required this.emisor,
    required this.cantidad,
    required this.precio,
    required this.moneda,
    required this.tipoOperacion,
    required this.mercado,
    required this.tipoMercado,
    required this.situacionOrden,
    required this.codigoRefrendo,
    required this.refrendado,
  });

  factory OrdenRentaVariable.fromJson(Map<String, dynamic> json) =>
      OrdenRentaVariable(
        nroOrden: json["nroOrden"],
        tipoInversion: json["tipoInversion"],
        fechaRegistro: json["fechaRegistro"],
        fechaVencimiento: json["fechaVencimiento"],
        fechaRefrendo: json["fechaRefrendo"],
        valor: json["valor"],
        emisor: json["emisor"],
        cantidad: json["cantidad"],
        precio: json["precio"],
        moneda: json["moneda"],
        tipoOperacion: json["tipoOperacion"],
        mercado: json["mercado"],
        tipoMercado: json["tipoMercado"],
        situacionOrden: json["situacionOrden"],
        codigoRefrendo: json["codigoRefrendo"],
        refrendado: json["refrendado"],
      );

  Map<String, dynamic> toJson() => {
        "nroOrden": nroOrden,
        "tipoInversion": tipoInversion,
        "fechaRegistro": fechaRegistro,
        "fechaVencimiento": fechaVencimiento,
        "fechaRefrendo": fechaRefrendo,
        "valor": valor,
        "emisor": emisor,
        "cantidad": cantidad,
        "precio": precio,
        "moneda": moneda,
        "tipoOperacion": tipoOperacion,
        "mercado": mercado,
        "tipoMercado": tipoMercado,
        "situacionOrden": situacionOrden,
        "codigoRefrendo": codigoRefrendo,
        "refrendado": refrendado,
      };
}
