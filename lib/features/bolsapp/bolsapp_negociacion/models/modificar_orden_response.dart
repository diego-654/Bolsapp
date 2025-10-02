class ModificarOrdenResponse {
  final bool valid;
  final Data data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  ModificarOrdenResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory ModificarOrdenResponse.fromJson(Map<String, dynamic> json) =>
      ModificarOrdenResponse(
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
  final int numOrden;
  final String clOrdId;
  final DateTime fecSys;
  final int cantidad;
  final double precio;
  final String tipoVigencia;
  final double precDisparo;
  final int visible;
  final DateTime fechaVenc;

  Data({
    required this.orderId,
    required this.numOrden,
    required this.clOrdId,
    required this.fecSys,
    required this.cantidad,
    required this.precio,
    required this.tipoVigencia,
    required this.precDisparo,
    required this.visible,
    required this.fechaVenc,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        orderId: json["orderID"],
        numOrden: json["numOrden"],
        clOrdId: json["clOrdID"],
        fecSys: DateTime.parse(json["fecSys"]),
        cantidad: json["cantidad"],
        precio: json["precio"]?.toDouble(),
        tipoVigencia: json["tipoVigencia"],
        precDisparo: json["precDisparo"]?.toDouble(),
        visible: json["visible"],
        fechaVenc: DateTime.parse(json["fechaVenc"]),
      );

  Map<String, dynamic> toJson() => {
        "orderID": orderId,
        "numOrden": numOrden,
        "clOrdID": clOrdId,
        "fecSys": fecSys.toIso8601String(),
        "cantidad": cantidad,
        "precio": precio,
        "tipoVigencia": tipoVigencia,
        "precDisparo": precDisparo,
        "visible": visible,
        "fechaVenc": fechaVenc.toIso8601String(),
      };
}
