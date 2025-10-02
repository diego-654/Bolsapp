class AhorroPromedioResponse {
  final String msg;
  final bool success;
  final int code;

  AhorroPromedioResponse({
    required this.msg,
    required this.success,
    required this.code,
  });

  factory AhorroPromedioResponse.fromJson(Map<String, dynamic> json) =>
      AhorroPromedioResponse(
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
