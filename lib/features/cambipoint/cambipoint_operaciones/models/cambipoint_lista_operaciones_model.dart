class ListaOperacionResponse {
    final String msg;
    final bool success;
    final int code;
    final List<Operacion> operaciones;

    ListaOperacionResponse({
        required this.msg,
        required this.success,
        required this.code,
        required this.operaciones,
    });

    factory ListaOperacionResponse.fromJson(Map<String, dynamic> json) => ListaOperacionResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        operaciones: List<Operacion>.from(json["data"].map((x) => Operacion.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(operaciones.map((x) => x.toJson())),
    };
}

class Operacion {
    final int idOperation;
    final String liquidationNumber;
    final String sabCode;
    final String clientDocumentType;
    final String clientDocumentNumber;
    final String clientName;
    final String exchangeRate;
    final String transactionType;
    final String currencyCode;
    final String amount;
    final String depositCurrencyCode;
    final String depositCurrency;
    final String depositAmount;
    final String remunerationCurrencyCode;
    final String remunerationCurrency;
    final String remunerationAmount;
    final String status;
    final String situationCode;
    final String situation;
    final String transactionStatus;
    final String registrationUser;
    final String registrationDate;
    final String registrationTime;
    final String comment;
    final String favoriteFlag;
    final bool tieneSaldo;

    Operacion({
        required this.idOperation,
        required this.liquidationNumber,
        required this.sabCode,
        required this.clientDocumentType,
        required this.clientDocumentNumber,
        required this.clientName,
        required this.exchangeRate,
        required this.transactionType,
        required this.currencyCode,
        required this.amount,
        required this.depositCurrencyCode,
        required this.depositCurrency,
        required this.depositAmount,
        required this.remunerationCurrencyCode,
        required this.remunerationCurrency,
        required this.remunerationAmount,
        required this.status,
        required this.situationCode,
        required this.situation,
        required this.transactionStatus,
        required this.registrationUser,
        required this.registrationDate,
        required this.registrationTime,
        required this.comment,
        required this.favoriteFlag,
        required this.tieneSaldo,
    });

    factory Operacion.fromJson(Map<String, dynamic> json) => Operacion(
        idOperation: json["idOperation"],
        liquidationNumber: json["liquidationNumber"],
        sabCode: json["sabCode"],
        clientDocumentType: json["clientDocumentType"],
        clientDocumentNumber: json["clientDocumentNumber"],
        clientName: json["clientName"],
        exchangeRate: json["exchangeRate"],
        transactionType: json["transactionType"],
        currencyCode: json["currencyCode"],
        amount: json["amount"],
        depositCurrencyCode: json["depositCurrencyCode"],
        depositCurrency: json["depositCurrency"],
        depositAmount: json["depositAmount"],
        remunerationCurrencyCode: json["remunerationCurrencyCode"],
        remunerationCurrency: json["remunerationCurrency"],
        remunerationAmount: json["remunerationAmount"],
        status: json["status"],
        situationCode: json["situationCode"],
        situation: json["situation"],
        transactionStatus: json["transactionStatus"],
        registrationUser: json["registrationUser"],
        registrationDate: json["registrationDate"],
        registrationTime: json["registrationTime"],
        comment: json["comment"],
        favoriteFlag: json["favoriteFlag"],
        tieneSaldo: json["tieneSaldo"],
    );

    Map<String, dynamic> toJson() => {
        "idOperation": idOperation,
        "liquidationNumber": liquidationNumber,
        "sabCode": sabCode,
        "clientDocumentType": clientDocumentType,
        "clientDocumentNumber": clientDocumentNumber,
        "clientName": clientName,
        "exchangeRate": exchangeRate,
        "transactionType": transactionType,
        "currencyCode": currencyCode,
        "amount": amount,
        "depositCurrencyCode": depositCurrencyCode,
        "depositCurrency": depositCurrency,
        "depositAmount": depositAmount,
        "remunerationCurrencyCode": remunerationCurrencyCode,
        "remunerationCurrency": remunerationCurrency,
        "remunerationAmount": remunerationAmount,
        "status": status,
        "situationCode": situationCode,
        "situation": situation,
        "transactionStatus": transactionStatus,
        "registrationUser": registrationUser,
        "registrationDate": registrationDate,
        "registrationTime": registrationTime,
        "comment": comment,
        "favoriteFlag": favoriteFlag,
        "tieneSaldo": tieneSaldo,
    };
}