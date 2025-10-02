class ListaFavoritosResponse {
    final String msg;
    final bool success;
    final int code;
    final List<Favorito> favoritos;

    ListaFavoritosResponse({
        required this.msg,
        required this.success,
        required this.code,
        required this.favoritos,
    });

    factory ListaFavoritosResponse.fromJson(Map<String, dynamic> json) => ListaFavoritosResponse(
        msg: json["msg"],
        success: json["success"],
        code: json["code"],
        favoritos: List<Favorito>.from(json["data"].map((x) => Favorito.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "msg": msg,
        "success": success,
        "code": code,
        "data": List<dynamic>.from(favoritos.map((x) => x.toJson())),
    };
}

class Favorito {
    final int id;
    final String sabCode;
    final String transaction;
    final double exchangeRate;
    final String originCurrencyCode;
    final String currencyOrigin;
    final double amountOrigin;
    final String destinationCurrencyCode;
    final String currencyDestination;
    final double amountDestination;
    final String originAccountType;
    final int originBankCode;
    final String originBankNameShort;
    final String originBankNameFull;
    final String originBankAccountNumber;
    final String destinationAccountType;
    final int destinationBankCode;
    final String destinationBankNameShort;
    final String destinationBankNameFull;
    final String destinationBankAccountNumber;
    final String state;
    final String operationNumber;
    final bool tieneSaldo;

    Favorito({
        required this.id,
        required this.sabCode,
        required this.transaction,
        required this.exchangeRate,
        required this.originCurrencyCode,
        required this.currencyOrigin,
        required this.amountOrigin,
        required this.destinationCurrencyCode,
        required this.currencyDestination,
        required this.amountDestination,
        required this.originAccountType,
        required this.originBankCode,
        required this.originBankNameShort,
        required this.originBankNameFull,
        required this.originBankAccountNumber,
        required this.destinationAccountType,
        required this.destinationBankCode,
        required this.destinationBankNameShort,
        required this.destinationBankNameFull,
        required this.destinationBankAccountNumber,
        required this.state,
        required this.operationNumber,
        required this.tieneSaldo,
    });

    factory Favorito.fromJson(Map<String, dynamic> json) => Favorito(
        id: json["id"],
        sabCode: json["sabCode"],
        transaction: json["transaction"],
        exchangeRate: json["exchangeRate"]?.toDouble(),
        originCurrencyCode: json["originCurrencyCode"],
        currencyOrigin: json["currencyOrigin"],
        amountOrigin: json["amountOrigin"]?.toDouble(),
        destinationCurrencyCode: json["destinationCurrencyCode"],
        currencyDestination: json["currencyDestination"],
        amountDestination: json["amountDestination"]?.toDouble(),
        originAccountType: json["originAccountType"],
        originBankCode: json["originBankCode"],
        originBankNameShort: json["originBankNameShort"],
        originBankNameFull: json["originBankNameFull"],
        originBankAccountNumber: json["originBankAccountNumber"],
        destinationAccountType: json["destinationAccountType"],
        destinationBankCode: json["destinationBankCode"],
        destinationBankNameShort: json["destinationBankNameShort"],
        destinationBankNameFull: json["destinationBankNameFull"],
        destinationBankAccountNumber: json["destinationBankAccountNumber"],
        state: json["state"],
        operationNumber: json["operationNumber"],
        tieneSaldo: json["tieneSaldo"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "sabCode": sabCode,
        "transaction": transaction,
        "exchangeRate": exchangeRate,
        "originCurrencyCode": originCurrencyCode,
        "currencyOrigin": currencyOrigin,
        "amountOrigin": amountOrigin,
        "destinationCurrencyCode": destinationCurrencyCode,
        "currencyDestination": currencyDestination,
        "amountDestination": amountDestination,
        "originAccountType": originAccountType,
        "originBankCode": originBankCode,
        "originBankNameShort": originBankNameShort,
        "originBankNameFull": originBankNameFull,
        "originBankAccountNumber": originBankAccountNumber,
        "destinationAccountType": destinationAccountType,
        "destinationBankCode": destinationBankCode,
        "destinationBankNameShort": destinationBankNameShort,
        "destinationBankNameFull": destinationBankNameFull,
        "destinationBankAccountNumber": destinationBankAccountNumber,
        "state": state,
        "operationNumber": operationNumber,
        "tieneSaldo": tieneSaldo,
    };
}
