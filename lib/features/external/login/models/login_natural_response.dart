class LoginResponse {
  final String msg;
  final int coderror;
  final bool success;
  final User? data;
  final String? token;

  LoginResponse({
    required this.msg,
    required this.coderror,
    required this.success,
    this.data,
    this.token,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        msg: json["msg"],
        coderror: json["coderror"],
        success: json["success"],
        data: json["data"] == null ? null : User.fromJson(json["data"]),
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "coderror": coderror,
        "success": success,
        "data": data?.toJson(),
        "token": token,
      };
}

class User {
  final String tipoLogin;
  final String codsab;
  final String codigoCorporativo;
  final String tipoCuenta;
  final String cuenta;
  final String tipoDocumentoCuenta;
  final String documentoCuenta;
  final String nroDocumentoCuenta;
  final String nombreEmpresa;
  final String tipoDocumento;
  final String nroDocumento;
  final String nombreCompleto;
  final String email;
  final String telefono;

  User({
    required this.tipoLogin,
    required this.codsab,
    required this.codigoCorporativo,
    required this.tipoCuenta,
    required this.cuenta,
    required this.tipoDocumentoCuenta,
    required this.documentoCuenta,
    required this.nroDocumentoCuenta,
    required this.nombreEmpresa,
    required this.tipoDocumento,
    required this.nroDocumento,
    required this.nombreCompleto,
    required this.email,
    required this.telefono,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
        tipoLogin: json["tipo_login"],
        codsab: json["codsab"],
        codigoCorporativo: json["codigo_corporativo"],
        tipoCuenta: json["tipo_cuenta"],
        cuenta: json["cuenta"],
        tipoDocumentoCuenta: json["tipo_documento_cuenta"],
        documentoCuenta: json["documento_cuenta"],
        nroDocumentoCuenta: json["nro_documento_cuenta"],
        nombreEmpresa: json["nombre_empresa"],
        tipoDocumento: json["tipo_documento"],
        nroDocumento: json["nro_documento"],
        nombreCompleto: json["nombre_completo"],
        email: json["email"],
        telefono: json["telefono"],
      );

  Map<String, dynamic> toJson() => {
        "tipo_login": tipoLogin,
        "codsab": codsab,
        "codigo_corporativo": codigoCorporativo,
        "tipo_cuenta": tipoCuenta,
        "cuenta": cuenta,
        "tipo_documento_cuenta": tipoDocumentoCuenta,
        "documento_cuenta": documentoCuenta,
        "nro_documento_cuenta": nroDocumentoCuenta,
        "nombre_empresa": nombreEmpresa,
        "tipo_documento": tipoDocumento,
        "nro_documento": nroDocumento,
        "nombre_completo": nombreCompleto,
        "email": email,
        "telefono": telefono,
      };
}
