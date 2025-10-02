import 'package:sab_bolsapp/features/cambipoint/cambipoint_operaciones/models/cambipoint_lista_operaciones_model.dart';

class VerDetalleOperacionResponse {
    final String msg;
    final bool success;
    final int code;
    final List<Operacion> operaciones;
    final List<Cuenta> cuentaDeposito;
    final List<Cuenta> cuentaRetribucion;

    VerDetalleOperacionResponse({
        required this.msg,
        required this.success,
        required this.code,
        required this.operaciones,
        required this.cuentaDeposito,
        required this.cuentaRetribucion,
    });

    factory VerDetalleOperacionResponse.fromJson(Map<String, dynamic> json) => VerDetalleOperacionResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        operaciones: List<Operacion>.from(json["data"].map((x) => Operacion.fromJson(x))),
        cuentaDeposito: List<Cuenta>.from(json["cuentaDeposito"].map((x) => Cuenta.fromJson(x))),
        cuentaRetribucion: List<Cuenta>.from(json["cuentaRetribucion"].map((x) => Cuenta.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(operaciones.map((x) => x.toJson())),
        "cuentaDeposito": List<Cuenta>.from(cuentaDeposito.map((x) => x.toJson())),
        "cuentaRetribucion": List<Cuenta>.from(cuentaRetribucion.map((x) => x.toJson())),
    };
}

class Cuenta {
    final String sabCode;
    final int idOperation;
    final String currencyCode;
    final String currency;
    final String bankCode;
    final String bankName;
    final String accountNumber;
    final String paymentMethodCode;
    final String paymentMethod;

    Cuenta({
        required this.sabCode,
        required this.idOperation,
        required this.currencyCode,
        required this.currency,
        required this.bankCode,
        required this.bankName,
        required this.accountNumber,
        required this.paymentMethodCode,
        required this.paymentMethod,
    });

    factory Cuenta.fromJson(Map<String, dynamic> json) => Cuenta(
        sabCode: json["sabCode"],
        idOperation: json["idOperation"],
        currencyCode: json["currencyCode"],
        currency: json["currency"],
        bankCode: json["bankCode"],
        bankName: json["bankName"],
        accountNumber: json["accountNumber"],
        paymentMethodCode: json["paymentMethodCode"],
        paymentMethod: json["paymentMethod"],
    );

    Map<String, dynamic> toJson() => {
        "sabCode": sabCode,
        "idOperation": idOperation,
        "currencyCode": currencyCode,
        "currency": currency,
        "bankCode": bankCode,
        "bankName": bankName,
        "accountNumber": accountNumber,
        "paymentMethodCode": paymentMethodCode,
        "paymentMethod": paymentMethod,
    };
}