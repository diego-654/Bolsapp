class EstatusOperacionResponse {
  final String msg;
  final bool success;
  final int code;
  final List<EstadoService> data;

  EstatusOperacionResponse({
    required this.msg,
    required this.success,
    required this.code,
    required this.data,
  });

  factory EstatusOperacionResponse.fromJson(Map<String, dynamic> json) =>
      EstatusOperacionResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        data: List<EstadoService>.from(json["data"].map((x) => EstadoService.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class EstadoService {
  final String code;
  final String statusApp;
  final String internalStatus;
  final String situation;

  EstadoService({
    required this.code,
    required this.statusApp,
    required this.internalStatus,
    required this.situation,
  });

  factory EstadoService.fromJson(Map<String, dynamic> json) => EstadoService(
        code: json["code"],
        statusApp: json["statusApp"],
        internalStatus: json["internalStatus"],
        situation: json["situation"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "statusApp": statusApp,
        "internalStatus": internalStatus,
        "situation": situation,
      };
}
