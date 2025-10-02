class ActualizarDatoResponse {
    final String msg;
    final bool success;
    final int? coderror;

    ActualizarDatoResponse({
        required this.msg,
        required this.success,
        this.coderror,
    });

    factory ActualizarDatoResponse.fromJson(Map<String, dynamic> json) => ActualizarDatoResponse(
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
