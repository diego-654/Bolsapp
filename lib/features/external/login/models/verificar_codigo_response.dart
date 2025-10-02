class VerificarCodigoResponse {
    final String msg;
    final bool success;
    final int? coderror;

    VerificarCodigoResponse({
        required this.msg,
        required this.success,
        this.coderror,
    });

    factory VerificarCodigoResponse.fromJson(Map<String, dynamic> json) => VerificarCodigoResponse(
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