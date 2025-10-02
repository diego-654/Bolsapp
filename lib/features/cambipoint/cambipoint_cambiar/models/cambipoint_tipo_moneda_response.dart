class TipoMonedaResponse {
  final String msg;
  final bool success;
  final int code;
  final List<TipoMoneda> data;

  TipoMonedaResponse({
    required this.msg,
    required this.success,
    required this.code,
    required this.data,
  });

  factory TipoMonedaResponse.fromJson(Map<String, dynamic> json) =>
      TipoMonedaResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        data: List<TipoMoneda>.from(json["data"].map((x) => TipoMoneda.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class TipoMoneda {
  final String code;
  final String description;
  final String? symbol;

  TipoMoneda({
    required this.code,
    required this.description,
    required this.symbol,
  });

  factory TipoMoneda.fromJson(Map<String, dynamic> json) => TipoMoneda(
        code: json["code"],
        description: json["description"],
        symbol: json["symbol"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "description": description,
        "symbol": symbol,
      };
}
