class RegistrarOperacionResponse {
    final bool success;
    final String msg;
    final int code;
    final String operationId;
    final String liquidationNumber;
    final DateTime registrationDate;
    final String registrationTime;
    final OperacionService data;

    RegistrarOperacionResponse({
        required this.success,
        required this.msg,
        required this.code,
        required this.operationId,
        required this.liquidationNumber,
        required this.registrationDate,
        required this.registrationTime,
        required this.data,
    });

    factory RegistrarOperacionResponse.fromJson(Map<String, dynamic> json) => RegistrarOperacionResponse(
        success: json["success"],
        msg: json["msg"],
        code: json["code"],
        operationId: json["operationId"],
        liquidationNumber: json["liquidationNumber"],
        registrationDate: DateTime.parse(json["registrationDate"]),
        registrationTime: json["registrationTime"],
        data: OperacionService.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
        "code": code,
        "operationId": operationId,
        "liquidationNumber": liquidationNumber,
        "registrationDate": "${registrationDate.year.toString().padLeft(4, '0')}-${registrationDate.month.toString().padLeft(2, '0')}-${registrationDate.day.toString().padLeft(2, '0')}",
        "registrationTime": registrationTime,
        "data": data.toJson(),
    };
}

class OperacionService {
    final String sabCode;
    final double exchangeRate;
    final String typeOperation;
    final String typeDepositCurrency;
    final double depositAmount;
    final String typeRewardCurrency;
    final double rewardAmount;
    final String userRegistration;
    final String environment;
    final String channel;
    final String portfolio;
    final String originBankAccountType;
    final String originBankCode;
    final String shortNameBankOrigin;
    final String fullNameBankOrigin;
    final String bankAccountNumberOrigin;
    final String paymentMethodCodeOrigin;
    final String destinationBankAccountType;
    final String destinationBankCode;
    final String shortNameBankDestination;
    final String fullNameBankDestination;
    final String bankAccountNumberDestination;
    final String paymentMethodCodeDestination;

    OperacionService({
        required this.sabCode,
        required this.exchangeRate,
        required this.typeOperation,
        required this.typeDepositCurrency,
        required this.depositAmount,
        required this.typeRewardCurrency,
        required this.rewardAmount,
        required this.userRegistration,
        required this.environment,
        required this.channel,
        required this.portfolio,
        required this.originBankAccountType,
        required this.originBankCode,
        required this.shortNameBankOrigin,
        required this.fullNameBankOrigin,
        required this.bankAccountNumberOrigin,
        required this.paymentMethodCodeOrigin,
        required this.destinationBankAccountType,
        required this.destinationBankCode,
        required this.shortNameBankDestination,
        required this.fullNameBankDestination,
        required this.bankAccountNumberDestination,
        required this.paymentMethodCodeDestination,
    });

    factory OperacionService.fromJson(Map<String, dynamic> json) => OperacionService(
        sabCode: json["sabCode"],
        exchangeRate: json["exchangeRate"]?.toDouble(),
        typeOperation: json["typeOperation"],
        typeDepositCurrency: json["typeDepositCurrency"],
        depositAmount: json["depositAmount"]?.toDouble(),
        typeRewardCurrency: json["typeRewardCurrency"],
        rewardAmount: json["rewardAmount"]?.toDouble(),
        userRegistration: json["userRegistration"],
        environment: json["environment"],
        channel: json["channel"],
        portfolio: json["portfolio"],
        originBankAccountType: json["originBankAccountType"],
        originBankCode: json["originBankCode"],
        shortNameBankOrigin: json["shortNameBankOrigin"],
        fullNameBankOrigin: json["FullNameBankOrigin"],
        bankAccountNumberOrigin: json["bankAccountNumberOrigin"],
        paymentMethodCodeOrigin: json["paymentMethodCodeOrigin"],
        destinationBankAccountType: json["destinationBankAccountType"],
        destinationBankCode: json["destinationBankCode"],
        shortNameBankDestination: json["shortNameBankDestination"],
        fullNameBankDestination: json["FullNameBankDestination"],
        bankAccountNumberDestination: json["bankAccountNumberDestination"],
        paymentMethodCodeDestination: json["paymentMethodCodeDestination"],
    );

    Map<String, dynamic> toJson() => {
        "sabCode": sabCode,
        "exchangeRate": exchangeRate,
        "typeOperation": typeOperation,
        "typeDepositCurrency": typeDepositCurrency,
        "depositAmount": depositAmount,
        "typeRewardCurrency": typeRewardCurrency,
        "rewardAmount": rewardAmount,
        "userRegistration": userRegistration,
        "environment": environment,
        "channel": channel,
        "portfolio": portfolio,
        "originBankAccountType": originBankAccountType,
        "originBankCode": originBankCode,
        "shortNameBankOrigin": shortNameBankOrigin,
        "FullNameBankOrigin": fullNameBankOrigin,
        "bankAccountNumberOrigin": bankAccountNumberOrigin,
        "paymentMethodCodeOrigin": paymentMethodCodeOrigin,
        "destinationBankAccountType": destinationBankAccountType,
        "destinationBankCode": destinationBankCode,
        "shortNameBankDestination": shortNameBankDestination,
        "FullNameBankDestination": fullNameBankDestination,
        "bankAccountNumberDestination": bankAccountNumberDestination,
        "paymentMethodCodeDestination": paymentMethodCodeDestination,
    };
}

// class Operacion {
//   final String id;
//   final DateTime? fecha;
//   final double montoSoles;
//   final double montoDolares;
//   final TipoCambio tipoCambio;
//   final Estado estado;
//   final CuentaCoril? cuentaCorilOrigenSeleccionada;
//   final CuentaCoril? cuentaCorilDestinoSeleccionada;
//   final CuentaBancaria? cuentaBancariaOrigenSeleccionada;
//   final CuentaBancaria? cuentaBancariaDestinoSeleccionada;
//   final String cambioUtilizado;
//   final Uint8List? comprobante;
//   final String comprobanteName;
//   final bool isFavorito;

//   Operacion({
//     required this.id,
//     required this.montoSoles,
//     required this.montoDolares,
//     required this.tipoCambio,
//     required this.estado,
//     required this.cambioUtilizado,
//     this.fecha,
//     this.cuentaCorilOrigenSeleccionada,
//     this.cuentaCorilDestinoSeleccionada,
//     this.cuentaBancariaOrigenSeleccionada,
//     this.cuentaBancariaDestinoSeleccionada,
//     this.comprobante,
//     required this.comprobanteName,
//     this.isFavorito = false,
//   });

//   Operacion copyWith({
//     String? id,
//     DateTime? fecha,
//     double? montoSoles,
//     double? montoDolares,
//     TipoCambio? tipoCambio,
//     Estado? estado,
//     ValueGetter<CuentaCoril?>? cuentaCorilOrigenSeleccionada,
//     ValueGetter<CuentaCoril?>? cuentaCorilDestinoSeleccionada,
//     ValueGetter<CuentaBancaria?>? cuentaBancariaOrigenSeleccionada,
//     ValueGetter<CuentaBancaria?>? cuentaBancariaDestinoSeleccionada,
//     String? cambioUtilizado,
//     ValueGetter<Uint8List?>? comprobante,
//     ValueGetter<String>? comprobanteName,
//     bool? isFavorito,
//   }) {
//     return Operacion(
//       id: id ?? this.id,
//       fecha: fecha ?? this.fecha,
//       montoSoles: montoSoles ?? this.montoSoles,
//       montoDolares: montoDolares ?? this.montoDolares,
//       tipoCambio: tipoCambio ?? this.tipoCambio,
//       estado: estado ?? this.estado,
//       cuentaCorilOrigenSeleccionada: cuentaCorilOrigenSeleccionada != null
//           ? cuentaCorilOrigenSeleccionada()
//           : this.cuentaCorilOrigenSeleccionada,
//       cuentaCorilDestinoSeleccionada: cuentaCorilDestinoSeleccionada != null
//           ? cuentaCorilDestinoSeleccionada()
//           : this.cuentaCorilDestinoSeleccionada,
//       cuentaBancariaOrigenSeleccionada: cuentaBancariaOrigenSeleccionada != null
//           ? cuentaBancariaOrigenSeleccionada()
//           : this.cuentaBancariaOrigenSeleccionada,
//       cuentaBancariaDestinoSeleccionada:
//           cuentaBancariaDestinoSeleccionada != null
//               ? cuentaBancariaDestinoSeleccionada()
//               : this.cuentaBancariaDestinoSeleccionada,
//       cambioUtilizado: cambioUtilizado ?? this.cambioUtilizado,
//       comprobante: comprobante != null ? comprobante() : this.comprobante,
//       comprobanteName: comprobanteName != null ? comprobanteName() : this.comprobanteName,
//       isFavorito: isFavorito ?? this.isFavorito,
//     );
//   }
// }