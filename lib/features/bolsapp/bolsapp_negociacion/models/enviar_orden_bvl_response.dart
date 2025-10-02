class EnviarOrdenBvlResponse {
  final bool valid;
  final Data data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  EnviarOrdenBvlResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory EnviarOrdenBvlResponse.fromJson(Map<String, dynamic> json) =>
      EnviarOrdenBvlResponse(
        valid: json["valid"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": data.toJson(),
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}

class Data {
  final String orderId;
  final String clOrdId;
  final dynamic cliPartyId;
  final String valor;
  final String? securityId;
  final String comVen;
  final DateTime fecCreacion;
  final int cantidad;
  final String tipOrden;
  final double precio;
  final String tipoVigencia;
  final DateTime fecVencimiento;
  final String usuario;
  final int numOrden;
  final String moneda;

  Data({
    required this.orderId,
    required this.clOrdId,
    required this.cliPartyId,
    required this.valor,
    required this.securityId,
    required this.comVen,
    required this.fecCreacion,
    required this.cantidad,
    required this.tipOrden,
    required this.precio,
    required this.tipoVigencia,
    required this.fecVencimiento,
    required this.usuario,
    required this.numOrden,
    required this.moneda,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        orderId: json["orderID"],
        clOrdId: json["clOrdID"],
        cliPartyId: json["cliPartyId"],
        valor: json["valor"],
        securityId: json["securityID"] ?? '',
        comVen: json["comVen"],
        fecCreacion: DateTime.parse(json["fecCreacion"]),
        cantidad: json["cantidad"],
        tipOrden: json["tipOrden"],
        precio: json["precio"]?.toDouble(),
        tipoVigencia: json["tipoVigencia"],
        fecVencimiento: DateTime.parse(json["fecVencimiento"]),
        usuario: json["usuario"],
        numOrden: json["numOrden"],
        moneda: json["moneda"],
      );

  Map<String, dynamic> toJson() => {
        "orderID": orderId,
        "clOrdID": clOrdId,
        "cliPartyId": cliPartyId,
        "valor": valor,
        "comVen": comVen,
        "fecCreacion": fecCreacion.toIso8601String(),
        "cantidad": cantidad,
        "tipOrden": tipOrden,
        "precio": precio,
        "tipoVigencia": tipoVigencia,
        "fecVencimiento": fecVencimiento.toIso8601String(),
        "usuario": usuario,
        "numOrden": numOrden,
        "moneda": moneda,
      };
}
