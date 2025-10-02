class OrdenesVigentesResponse {
  final bool valid;
  final List<OrdenVigente> data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  OrdenesVigentesResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory OrdenesVigentesResponse.fromJson(Map<String, dynamic> json) =>
      OrdenesVigentesResponse(
        valid: json["valid"],
        data: List<OrdenVigente>.from(
            json["data"].map((x) => OrdenVigente.fromJson(x))),
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}

class OrdenVigente {
  final String? nord11;
  final String? clOrdId;
  final String numOrden;
  final String cv;
  final String valor;
  final String estado;
  final String estadoDes;
  final String tipo;
  final String tipoDes;
  final String vigencia;
  final String cantidad;
  final dynamic visible;
  final String moneda;
  final double precio;
  final double precDisparo;
  final double precEjecutado;
  final String cantidadEjecutada;

  OrdenVigente({
    required this.nord11,
    required this.clOrdId,
    required this.numOrden,
    required this.cv,
    required this.valor,
    required this.estado,
    required this.estadoDes,
    required this.tipo,
    required this.tipoDes,
    required this.vigencia,
    required this.cantidad,
    required this.visible,
    required this.moneda,
    required this.precio,
    required this.precDisparo,
    required this.precEjecutado,
    required this.cantidadEjecutada,
  });

  factory OrdenVigente.fromJson(Map<String, dynamic> json) => OrdenVigente(
        nord11: json["nord11"] ?? '',
        clOrdId: json["clOrdId"] ?? '',
        numOrden: json["numOrden"],
        cv: json["cv"],
        valor: json["valor"],
        estado: json["estado"],
        estadoDes: json["estadoDes"],
        tipo: json["tipo"],
        tipoDes: json["tipoDes"],
        vigencia: json["vigencia"],
        cantidad: json["cantidad"],
        visible: json["visible"],
        moneda: json["moneda"],
        precio: json["precio"]?.toDouble(),
        precDisparo: json["precDisparo"]?.toDouble(),
        precEjecutado: json["precEjecutado"]?.toDouble(),
        cantidadEjecutada: json["cantidadEjecutada"],
      );

  Map<String, dynamic> toJson() => {
        "nord11": nord11,
        "clOrdId": clOrdId,
        "numOrden": numOrden,
        "cv": cv,
        "valor": valor,
        "estado": estado,
        "estadoDes": estadoDes,
        "tipo": tipo,
        "tipoDes": tipoDes,
        "vigencia": vigencia,
        "cantidad": cantidad,
        "visible": visible,
        "moneda": moneda,
        "precio": precio,
        "precDisparo": precDisparo,
        "precEjecutado": precEjecutado,
        "cantidadEjecutada": cantidadEjecutada,
      };
}
