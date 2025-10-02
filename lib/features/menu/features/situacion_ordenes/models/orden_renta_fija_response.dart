class OrdenRentaFijaResponse {
  final List<OrdenRentaFija>? data;
  final int coderror;
  final bool success;
  final String? msg;

  OrdenRentaFijaResponse({
    this.data,
    required this.coderror,
    required this.success,
    this.msg,
  });

  factory OrdenRentaFijaResponse.fromJson(Map<String, dynamic> json) =>
      OrdenRentaFijaResponse(
        data: json["data"] == null
            ? []
            : List<OrdenRentaFija>.from(
                json["data"]!.map((x) => OrdenRentaFija.fromJson(x))),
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

class OrdenRentaFija {
  final String nroOrden;
  final String tipoInversion;
  final String fechaRegistro;
  final String fechaVencimiento;
  final String fechaRefrendo;
  final String valor;
  final String emisor;
  final String obligado;
  final String cantidad;
  final String precio;
  final String moneda;
  final String tipoMercado;
  final String estado;
  final String codigoRefrendo;
  final String refrendado;
  final String codigoTipoOrden;
  final String tipoOrden;

  OrdenRentaFija({
    required this.nroOrden,
    required this.tipoInversion,
    required this.fechaRegistro,
    required this.fechaVencimiento,
    required this.fechaRefrendo,
    required this.valor,
    required this.emisor,
    required this.obligado,
    required this.cantidad,
    required this.precio,
    required this.moneda,
    required this.tipoMercado,
    required this.estado,
    required this.codigoRefrendo,
    required this.refrendado,
    required this.codigoTipoOrden,
    required this.tipoOrden,
  });

  factory OrdenRentaFija.fromJson(Map<String, dynamic> json) => OrdenRentaFija(
        nroOrden: json["nroOrden"],
        tipoInversion: json["tipoInversion"],
        fechaRegistro: json["fechaRegistro"],
        fechaVencimiento: json["fechaVencimiento"],
        fechaRefrendo: json["fechaRefrendo"],
        valor: json["valor"],
        emisor: json["emisor"],
        obligado: json["obligado"],
        cantidad: json["cantidad"],
        precio: json["precio"],
        moneda: json["moneda"],
        tipoMercado: json["tipoMercado"],
        estado: json["estado"],
        codigoRefrendo: json["codigoRefrendo"],
        refrendado: json["refrendado"],
        codigoTipoOrden: json["codigoTipoOrden"],
        tipoOrden: json["tipoOrden"],
      );

  Map<String, dynamic> toJson() => {
        "nroOrden": nroOrden,
        "tipoInversion": tipoInversion,
        "fechaRegistro": fechaRegistro,
        "fechaVencimiento": fechaVencimiento,
        "fechaRefrendo": fechaRefrendo,
        "valor": valor,
        "emisor": emisor,
        "obligado": obligado,
        "cantidad": cantidad,
        "precio": precio,
        "moneda": moneda,
        "tipoMercado": tipoMercado,
        "estado": estado,
        "codigoRefrendo": codigoRefrendo,
        "refrendado": refrendado,
        "codigoTipoOrden": codigoTipoOrden,
        "tipoOrden": tipoOrden,
      };
}
