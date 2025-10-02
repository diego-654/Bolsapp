class EnvioCodigoDispositivoResponse {
    final String msg;
    final bool success;
    final int? coderror;

    EnvioCodigoDispositivoResponse({
        required this.msg,
        required this.success,
        this.coderror,
    });

    factory EnvioCodigoDispositivoResponse.fromJson(Map<String, dynamic> json) => EnvioCodigoDispositivoResponse(
        msg: json["msg"],
        success: json["success"],
        coderror: json["coderror"],
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "coderror": coderror,
    };
}
