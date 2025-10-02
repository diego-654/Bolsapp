class EnvioCodigoResponse {
    final String msg;
    final int? coderror;
    final bool success;

    EnvioCodigoResponse({
        required this.msg,
        this.coderror,
        required this.success,
    });

    factory EnvioCodigoResponse.fromJson(Map<String, dynamic> json) => EnvioCodigoResponse(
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

