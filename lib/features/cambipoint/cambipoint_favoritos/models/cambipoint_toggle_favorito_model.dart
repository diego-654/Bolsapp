import 'package:sab_bolsapp/features/cambipoint/cambipoint_favoritos/models/cambipoint_lista_favoritos_model.dart';

class ToggleFavoriteResponse {
  final String msg;
  final bool success;
  final int code;
  final List<Favorito> data;

  ToggleFavoriteResponse({
    required this.msg,
    required this.success,
    required this.code,
    required this.data,
  });

  factory ToggleFavoriteResponse.fromJson(Map<String, dynamic> json) =>
      ToggleFavoriteResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        data:
            List<Favorito>.from(json["data"].map((x) => Favorito.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}
