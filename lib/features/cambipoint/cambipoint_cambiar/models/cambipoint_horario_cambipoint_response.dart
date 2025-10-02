class HorarioCambipointResponse {
    final String msg;
    final bool success;
    final int code;
    final List<Datum> data;

    HorarioCambipointResponse({
        required this.msg,
        required this.success,
        required this.code,
        required this.data,
    });

    factory HorarioCambipointResponse.fromJson(Map<String, dynamic> json) => HorarioCambipointResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    final String estado;
    final int codigo;
    final String hora;

    Datum({
        required this.estado,
        required this.codigo,
        required this.hora,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        estado: json["estado"],
        codigo: json["codigo"],
        hora: json["hora"],
    );

    Map<String, dynamic> toJson() => {
        "estado": estado,
        "codigo": codigo,
        "hora": hora,
    };
}
