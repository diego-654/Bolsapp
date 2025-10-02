class CuentasCorilResponse {
    final String msg;
    final bool success;
    final int code;
    final List<CuentaCoril> data;

    CuentasCorilResponse({
        required this.msg,
        required this.success,
        required this.code,
        required this.data,
    });

    factory CuentasCorilResponse.fromJson(Map<String, dynamic> json) => CuentasCorilResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        data: List<CuentaCoril>.from(json["data"].map((x) => CuentaCoril.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class CuentaCoril {
    final String codigoSab;
    final String nroDocumento;
    final String fullName;
    final String nombreCuenta;
    final String codigoPortafolio;
    final String portafolio;
    final num saldo;
    final bool tieneSaldo;

    CuentaCoril({
        required this.codigoSab,
        required this.nroDocumento,
        required this.fullName,
        required this.nombreCuenta,
        required this.codigoPortafolio,
        required this.portafolio,
        required this.saldo,
        required this.tieneSaldo,
    });

    factory CuentaCoril.fromJson(Map<String, dynamic> json) => CuentaCoril(
        codigoSab: json["codigo_sab"],
        nroDocumento: json["nroDocumento"],
        fullName: json["full_name"],
        nombreCuenta: json["nombre_cuenta"],
        codigoPortafolio: json["codigo_portafolio"],
        portafolio: json["portafolio"],
        saldo: json["saldo"],
        tieneSaldo: json["tieneSaldo"],
    );

    Map<String, dynamic> toJson() => {
        "codigo_sab": codigoSab,
        "nroDocumento": nroDocumento,
        "full_name": fullName,
        "nombre_cuenta": nombreCuenta,
        "codigo_portafolio": codigoPortafolio,
        "portafolio": portafolio,
        "saldo": saldo,
        "tieneSaldo": tieneSaldo,
    };
}

// class CuentaCoril {
//   final String id;
//   final String clienteNombre;
//   final String saldo;
//   final String codigo;
//   final String tipoCambio;
  
//   CuentaCoril({
//     required this.id,
//     required this.clienteNombre,
//     required this.saldo,
//     required this.codigo,
//     required this.tipoCambio,
//   });
// }
