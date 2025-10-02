class TimerResponse {
    final String msg;
    final bool success;
    final int code;
    final List<Datum> data;

    TimerResponse({
        required this.msg,
        required this.success,
        required this.code,
        required this.data,
    });

    factory TimerResponse.fromJson(Map<String, dynamic> json) => TimerResponse(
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
    final DateTime currentTime;
    final DateTime validUntil;
    final int validUntilMilliseconds;
    final String fxRateBuy;
    final String fxRateSell;
    final String transaction;
    final String sourceCurrency;
    final String sourceAmount;
    final String targetCurrency;
    final String targetAmount;

    Datum({
        required this.currentTime,
        required this.validUntil,
        required this.validUntilMilliseconds,
        required this.fxRateBuy,
        required this.fxRateSell,
        required this.transaction,
        required this.sourceCurrency,
        required this.sourceAmount,
        required this.targetCurrency,
        required this.targetAmount,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        currentTime: DateTime.parse(json["currentTime"]),
        validUntil: DateTime.parse(json["validUntil"]),
        validUntilMilliseconds: json["validUntilMilliseconds"],
        fxRateBuy: json["fxRateBuy"],
        fxRateSell: json["fxRateSell"],
        transaction: json["transaction"],
        sourceCurrency: json["sourceCurrency"],
        sourceAmount: json["sourceAmount"],
        targetCurrency: json["targetCurrency"],
        targetAmount: json["targetAmount"],
    );

    Map<String, dynamic> toJson() => {
        "currentTime": currentTime.toIso8601String(),
        "validUntil": validUntil.toIso8601String(),
        "validUntilMilliseconds": validUntilMilliseconds,
        "fxRateBuy": fxRateBuy,
        "fxRateSell": fxRateSell,
        "transaction": transaction,
        "sourceCurrency": sourceCurrency,
        "sourceAmount": sourceAmount,
        "targetCurrency": targetCurrency,
        "targetAmount": targetAmount,
    };
}
