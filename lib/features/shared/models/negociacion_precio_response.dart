class NegociacionPreciosResponse {
  final List<NegociacionPrecio> data;
  final bool success;

  NegociacionPreciosResponse({
    required this.data,
    required this.success,
  });

  factory NegociacionPreciosResponse.fromJson(Map<String, dynamic> json) =>
      NegociacionPreciosResponse(
        data: List<NegociacionPrecio>.from(
            json["data"].map((x) => NegociacionPrecio.fromJson(x))),
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "success": success,
      };
}

class NegociacionPrecio {
  final String codigo;
  final String valor;

  NegociacionPrecio({
    required this.codigo,
    required this.valor,
  });

  factory NegociacionPrecio.fromJson(Map<String, dynamic> json) =>
      NegociacionPrecio(
        codigo: json["codigo"],
        valor: json["valor"],
      );

  Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "valor": valor,
      };
}
