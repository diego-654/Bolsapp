class GenerateEeccResponse {
    final bool estado;
    final int status;
    final String mensaje;
    final Payload payload;
    final Detalle? detalle;

    GenerateEeccResponse({
        required this.estado,
        required this.status,
        required this.mensaje,
        required this.payload,
        required this.detalle,
    });

    factory GenerateEeccResponse.fromJson(Map<String, dynamic> json) => GenerateEeccResponse(
        estado: json["estado"],
        status: json["status"],
        mensaje: json["mensaje"],
        payload: Payload.fromJson(json["payload"]),
        detalle: json["detalle"] == null ? null : Detalle.fromJson(json["detalle"]),
    );

    Map<String, dynamic> toJson() => {
        "estado": estado,
        "status": status,
        "mensaje": mensaje,
        "payload": payload.toJson(),
        "detalle": detalle?.toJson(),
    };
}

class Detalle {
    final String mensaje;

    Detalle({
        required this.mensaje,
    });

    factory Detalle.fromJson(Map<String, dynamic> json) => Detalle(
        mensaje: json["mensaje"],
    );

    Map<String, dynamic> toJson() => {
        "mensaje": mensaje,
    };
}

class Payload {
    final bool? estado;
    final String? mensaje;
    final String? body;

    Payload({
        required this.estado,
        required this.mensaje,
        required this.body,
    });

    factory Payload.fromJson(Map<String, dynamic> json) => Payload(
        estado: json["estado"],
        mensaje: json["mensaje"],
        body: json["body"],
    );

    Map<String, dynamic> toJson() => {
        "estado": estado,
        "mensaje": mensaje,
        "body": body,
    };
}
