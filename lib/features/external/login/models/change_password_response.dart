class ChangePasswordResponse {
    final String msg;
    final int? coderror;
    final bool success;

    ChangePasswordResponse({
        required this.msg,
        this.coderror,
        required this.success,
    });

    factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) => ChangePasswordResponse(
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
