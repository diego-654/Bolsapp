class DetalleUsuarioNaturalResponse {
  final String msg;
  final int coderror;
  final bool success;
  final DetalleUsuarioNatural data;

  DetalleUsuarioNaturalResponse({
    required this.msg,
    required this.coderror,
    required this.success,
    required this.data,
  });

  factory DetalleUsuarioNaturalResponse.fromJson(Map<String, dynamic> json) =>
      DetalleUsuarioNaturalResponse(
        msg: json["msg"],
        coderror: json["coderror"],
        success: json["success"],
        data: DetalleUsuarioNatural.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "msg": msg,
        "coderror": coderror,
        "success": success,
        "data": data.toJson(),
      };
}

class DetalleUsuarioNatural {
  final String codsab;
  final String nombreCuenta;
  final String codigoTipoDocumento;
  final String tipoDocumento;
  final String nroDocumento;
  final String fechaNacimiento;
  final String genero;
  final String nombres;
  final String apellidoPaterno;
  final String apellidoMaterno;
  final String estadoCivil;
  final String nacionalidad;
  final String paisResidencia;
  final String telefono;
  final String email;
  final String hiddenEmail;
  final String hiddenTelefono;

  DetalleUsuarioNatural({
    required this.codsab,
    required this.nombreCuenta,
    required this.codigoTipoDocumento,
    required this.tipoDocumento,
    required this.nroDocumento,
    required this.fechaNacimiento,
    required this.genero,
    required this.nombres,
    required this.apellidoPaterno,
    required this.apellidoMaterno,
    required this.estadoCivil,
    required this.nacionalidad,
    required this.paisResidencia,
    required this.telefono,
    required this.email,
    required this.hiddenEmail,
    required this.hiddenTelefono,
  });

  factory DetalleUsuarioNatural.fromJson(Map<String, dynamic> json) =>
      DetalleUsuarioNatural(
        codsab: json["codsab"],
        nombreCuenta: json["nombre_cuenta"],
        codigoTipoDocumento: json["codigo_tipo_documento"],
        tipoDocumento: json["tipo_documento"],
        nroDocumento: json["nro_documento"],
        fechaNacimiento: json["fecha_nacimiento"],
        genero: json["genero"],
        nombres: json["nombres"],
        apellidoPaterno: json["apellido_paterno"],
        apellidoMaterno: json["apellido_materno"],
        estadoCivil: json["estadoCivil"],
        nacionalidad: json["nacionalidad"],
        paisResidencia: json["pais_residencia"],
        telefono: json["telefono"],
        email: json["email"],
        hiddenEmail: json["hidden_email"],
        hiddenTelefono: json["hidden_telefono"],
      );

  Map<String, dynamic> toJson() => {
        "codsab": codsab,
        "nombre_cuenta": nombreCuenta,
        "codigo_tipo_documento": codigoTipoDocumento,
        "tipo_documento": tipoDocumento,
        "nro_documento": nroDocumento,
        "fecha_nacimiento": fechaNacimiento,
        "genero": genero,
        "nombres": nombres,
        "apellido_paterno": apellidoPaterno,
        "apellido_materno": apellidoMaterno,
        "estadoCivil": estadoCivil,
        "nacionalidad": nacionalidad,
        "pais_residencia": paisResidencia,
        "telefono": telefono,
        "email": email,
        "hidden_email": hiddenEmail,
        "hidden_telefono": hiddenTelefono,
      };
}
