class VerificarCodigoDispositivoResponse {
    final String msg;
    final int? coderror;
    final bool success;

    VerificarCodigoDispositivoResponse({
        required this.msg,
        this.coderror,
        required this.success,
    });

    factory VerificarCodigoDispositivoResponse.fromJson(Map<String, dynamic> json) => VerificarCodigoDispositivoResponse(
        msg: json["msg"],
        coderror: json["coderror"],
        success: json["success"],
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "coderror": coderror,
        "success": success,
    };
}
