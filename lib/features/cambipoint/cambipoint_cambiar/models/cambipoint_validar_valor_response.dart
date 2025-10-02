class ValidarValorResponse {
    final String msg;
    final bool success;
    final int code;

    ValidarValorResponse({
        required this.msg,
        required this.success,
        required this.code,
    });

    factory ValidarValorResponse.fromJson(Map<String, dynamic> json) => ValidarValorResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
    };
}
