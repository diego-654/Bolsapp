class LoginCorebitResponse {
  final bool valid;
  final InfoLoginCorebit data;
  final dynamic message;
  final dynamic detail;
  final bool warning;

  LoginCorebitResponse({
    required this.valid,
    required this.data,
    required this.message,
    required this.detail,
    required this.warning,
  });

  factory LoginCorebitResponse.fromJson(Map<String, dynamic> json) =>
      LoginCorebitResponse(
        valid: json["valid"],
        data: InfoLoginCorebit.fromJson(json["data"]),
        message: json["message"],
        detail: json["detail"],
        warning: json["warning"],
      );

  Map<String, dynamic> toJson() => {
        "valid": valid,
        "data": data.toJson(),
        "message": message,
        "detail": detail,
        "warning": warning,
      };
}

class InfoLoginCorebit {
  final dynamic userName;
  final dynamic password;
  final String token;
  final String cbvl01;
  final String ccli01;
  final String ndoc01;
  final String nomcuenta;
  final String codigofix;
  final String comision;
  final String tc;

  InfoLoginCorebit({
    required this.userName,
    required this.password,
    required this.token,
    required this.cbvl01,
    required this.ccli01,
    required this.ndoc01,
    required this.nomcuenta,
    required this.codigofix,
    required this.comision,
    required this.tc,
  });

  factory InfoLoginCorebit.fromJson(Map<String, dynamic> json) =>
      InfoLoginCorebit(
        userName: json["userName"],
        password: json["password"],
        token: json["token"],
        cbvl01: json["cbvl01"],
        ccli01: json["ccli01"],
        ndoc01: json["ndoc01"],
        nomcuenta: json["nomcuenta"],
        codigofix: json["codigofix"],
        comision: json["comision"],
        tc: json["tc"],
      );

  Map<String, dynamic> toJson() => {
        "userName": userName,
        "password": password,
        "token": token,
        "cbvl01": cbvl01,
        "ccli01": ccli01,
        "ndoc01": ndoc01,
        "nomcuenta": nomcuenta,
        "codigofix": codigofix,
        "comision": comision,
        "tc": tc,
      };
}
