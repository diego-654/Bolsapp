class LineasProfundidadResponse {
  final bool valid;
  final LineasProfundidad data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  LineasProfundidadResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory LineasProfundidadResponse.fromJson(Map<String, dynamic> json) =>
      LineasProfundidadResponse(
        valid: json["valid"],
        data: LineasProfundidad.fromJson(json["data"]),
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

class LineasProfundidad {
  final List<TipoLineasProfundidad> compra;
  final List<TipoLineasProfundidad> venta;

  LineasProfundidad({
    required this.compra,
    required this.venta,
  });

  factory LineasProfundidad.fromJson(Map<String, dynamic> json) =>
      LineasProfundidad(
        compra: List<TipoLineasProfundidad>.from(
            json["compra"].map((x) => TipoLineasProfundidad.fromJson(x))),
        venta: List<TipoLineasProfundidad>.from(
            json["venta"].map((x) => TipoLineasProfundidad.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "compra": List<dynamic>.from(compra.map((x) => x.toJson())),
        "venta": List<dynamic>.from(venta.map((x) => x.toJson())),
      };
}

class TipoLineasProfundidad {
  final double precio;
  final int cantidad;

  TipoLineasProfundidad({
    required this.precio,
    required this.cantidad,
  });

  factory TipoLineasProfundidad.fromJson(Map<String, dynamic> json) =>
      TipoLineasProfundidad(
        precio: json["precio"]?.toDouble(),
        cantidad: json["cantidad"],
      );

  Map<String, dynamic> toJson() => {
        "precio": precio,
        "cantidad": cantidad,
      };
}
