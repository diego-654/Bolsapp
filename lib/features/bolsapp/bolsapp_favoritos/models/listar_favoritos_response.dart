class ListarFavoritosResponse {
  final bool valid;
  final List<FavoritoBolsapp> data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  ListarFavoritosResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory ListarFavoritosResponse.fromJson(Map<String, dynamic> json) =>
      ListarFavoritosResponse(
        valid: json["valid"],
        data: List<FavoritoBolsapp>.from(
            json["data"].map((x) => FavoritoBolsapp.fromJson(x))),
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

class FavoritoBolsapp {
  final String codcli;
  final int idfav;
  final String mercado;
  final String valor;
  final DateTime horaultimo;
  final DateTime fecultimo;
  final double variacionporc;
  final String precultimo;
  final double precmaximo;
  final double precminimo;
  final double precapertura;
  final int voldemanda;
  final int voloferta;
  final int volsesion;

  FavoritoBolsapp({
    required this.codcli,
    required this.idfav,
    required this.mercado,
    required this.valor,
    required this.horaultimo,
    required this.fecultimo,
    required this.variacionporc,
    required this.precultimo,
    required this.precmaximo,
    required this.precminimo,
    required this.precapertura,
    required this.voldemanda,
    required this.voloferta,
    required this.volsesion,
  });

  factory FavoritoBolsapp.fromJson(Map<String, dynamic> json) =>
      FavoritoBolsapp(
        codcli: json["codcli"],
        idfav: json["idfav"],
        mercado: json["mercado"],
        valor: json["valor"],
        horaultimo: DateTime.parse(json["horaultimo"]),
        fecultimo: DateTime.parse(json["fecultimo"]),
        variacionporc: json["variacionporc"]?.toDouble(),
        precultimo: json["precultimo"],
        precmaximo: json["precmaximo"]?.toDouble(),
        precminimo: json["precminimo"]?.toDouble(),
        precapertura: json["precapertura"]?.toDouble(),
        voldemanda: json["voldemanda"],
        voloferta: json["voloferta"],
        volsesion: json["volsesion"],
      );

  Map<String, dynamic> toJson() => {
        "codcli": codcli,
        "idfav": idfav,
        "mercado": mercado,
        "valor": valor,
        "horaultimo": horaultimo.toIso8601String(),
        "fecultimo": fecultimo.toIso8601String(),
        "variacionporc": variacionporc,
        "precultimo": precultimo,
        "precmaximo": precmaximo,
        "precminimo": precminimo,
        "precapertura": precapertura,
        "voldemanda": voldemanda,
        "voloferta": voloferta,
        "volsesion": volsesion,
      };
}
