class PortafoliosResponse {
  final List<Portafolio> data;
  final int coderror;
  final bool success;

  PortafoliosResponse({
    required this.data,
    required this.coderror,
    required this.success,
  });

  factory PortafoliosResponse.fromJson(Map<String, dynamic> json) =>
      PortafoliosResponse(
        data: List<Portafolio>.from(
            json["data"].map((x) => Portafolio.fromJson(x))),
        coderror: json["coderror"],
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "coderror": coderror,
        "success": success,
      };
}

class Portafolio {
  final String codigoSab;
  final String nroDocumento;
  final String fullName;
  final String nombreCuenta;
  final String codigoPortafolio;
  final String portafolio;

  Portafolio({
    required this.codigoSab,
    required this.nroDocumento,
    required this.fullName,
    required this.nombreCuenta,
    required this.codigoPortafolio,
    required this.portafolio,
  });

  factory Portafolio.fromJson(Map<String, dynamic> json) => Portafolio(
        codigoSab: json["codigo_sab"],
        nroDocumento: json["nroDocumento"],
        fullName: json["full_name"],
        nombreCuenta: json["nombre_cuenta"],
        codigoPortafolio: json["codigo_portafolio"],
        portafolio: json["portafolio"],
      );

  Map<String, dynamic> toJson() => {
        "codigo_sab": codigoSab,
        "nroDocumento": nroDocumento,
        "full_name": fullName,
        "nombre_cuenta": nombreCuenta,
        "codigo_portafolio": codigoPortafolio,
        "portafolio": portafolio,
      };
}
