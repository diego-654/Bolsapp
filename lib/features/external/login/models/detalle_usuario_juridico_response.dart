class DetalleUsuarioJuridicoResponse {
  final String msg;
  final int coderror;
  final bool success;
  final DetalleUsuarioJuridico data;

  DetalleUsuarioJuridicoResponse({
    required this.msg,
    required this.coderror,
    required this.success,
    required this.data,
  });

  factory DetalleUsuarioJuridicoResponse.fromJson(Map<String, dynamic> json) =>
      DetalleUsuarioJuridicoResponse(
        msg: json["msg"],
        coderror: json["coderror"],
        success: json["success"],
        data: DetalleUsuarioJuridico.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "coderror": coderror,
        "success": success,
        "data": data.toJson(),
      };
}

class DetalleUsuarioJuridico {
  final String codsab;
  final String codigoTipoDocumento;
  final String tipoDocumento;
  final String ruc;
  final String nombreEmpresa;
  final String actividadEconomica;
  final String pais;
  final String departamento;
  final String provincia;
  final String distrito;
  final String direccion;
  final String nombreCuenta;
  final String nombresContacto;
  final String apellidosContacto;
  final String cargo;
  final String telefono;
  final String correo;

  DetalleUsuarioJuridico({
    required this.codsab,
    required this.codigoTipoDocumento,
    required this.tipoDocumento,
    required this.ruc,
    required this.nombreEmpresa,
    required this.actividadEconomica,
    required this.pais,
    required this.departamento,
    required this.provincia,
    required this.distrito,
    required this.direccion,
    required this.nombreCuenta,
    required this.nombresContacto,
    required this.apellidosContacto,
    required this.cargo,
    required this.telefono,
    required this.correo,
  });

  factory DetalleUsuarioJuridico.fromJson(Map<String, dynamic> json) =>
      DetalleUsuarioJuridico(
        codsab: json["codsab"],
        codigoTipoDocumento: json["codigo_tipo_documento"],
        tipoDocumento: json["tipo_documento"],
        ruc: json["ruc"],
        nombreEmpresa: json["nombre_empresa"],
        actividadEconomica: json["actividad_economica"],
        pais: json["pais"],
        departamento: json["departamento"],
        provincia: json["provincia"],
        distrito: json["distrito"],
        direccion: json["direccion"],
        nombreCuenta: json["nombre_cuenta"],
        nombresContacto: json["nombres_contacto"],
        apellidosContacto: json["apellidos_contacto"],
        cargo: json["cargo"],
        telefono: json["telefono"],
        correo: json["correo"],
      );

  Map<String, dynamic> toJson() => {
        "codsab": codsab,
        "codigo_tipo_documento": codigoTipoDocumento,
        "tipo_documento": tipoDocumento,
        "ruc": ruc,
        "nombre_empresa": nombreEmpresa,
        "actividad_economica": actividadEconomica,
        "pais": pais,
        "departamento": departamento,
        "provincia": provincia,
        "distrito": distrito,
        "direccion": direccion,
        "nombre_cuenta": nombreCuenta,
        "nombres_contacto": nombresContacto,
        "apellidos_contacto": apellidosContacto,
        "cargo": cargo,
        "telefono": telefono,
        "correo": correo,
      };
}
