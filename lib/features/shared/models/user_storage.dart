import 'package:sab_bolsapp/features/shared/models/enums.dart';

class UserStorage {
  final String tipoDocumento;
  final String tipoCuenta;
  final String tipoDocumentoCuenta;
  final String ruc;
  final TipoUsuario tipoUsuario;
  final String numeroDocumento;
  final String numeroDocumentoCuenta;

  UserStorage({
    required this.tipoDocumento,
    required this.tipoCuenta,
    required this.tipoDocumentoCuenta,
    required this.ruc,
    required this.tipoUsuario,
    required this.numeroDocumento,
    required this.numeroDocumentoCuenta,
  });

  factory UserStorage.fromJson(Map<String, dynamic> json) => UserStorage(
        tipoDocumento: json["tipoDocumento"],
        tipoCuenta: json["tipoCuenta"],
        tipoDocumentoCuenta: json["tipoDocumentoCuenta"],
        ruc: json["ruc"],
        tipoUsuario: json["tipoUsuario"] == 'persona'
            ? TipoUsuario.persona
            : TipoUsuario.empresa,
        numeroDocumento: json["numeroDocumento"],
        numeroDocumentoCuenta: json["numeroDocumentoCuenta"],
      );

  Map<String, dynamic> toJson() => {
        "tipoDocumento": tipoDocumento,
        "tipoCuenta": tipoCuenta,
        "tipoDocumentoCuenta": tipoDocumentoCuenta,
        "ruc": ruc,
        "tipoUsuario": tipoUsuario.name,
        "numeroDocumento": numeroDocumento,
        "numeroDocumentoCuenta": numeroDocumentoCuenta,
      };
}
