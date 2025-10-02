
class TipoCambioResponse {
    final String baseCurrency;
    final String quoteCurrency;
    final double bidRate;
    final double askRate;
    final DateTime validFrom;
    final DateTime validUntil;
    final String operationType;

    TipoCambioResponse({
        required this.baseCurrency,
        required this.quoteCurrency,
        required this.bidRate,
        required this.askRate,
        required this.validFrom,
        required this.validUntil,
        required this.operationType,
    });

    factory TipoCambioResponse.fromJson(Map<String, dynamic> json) => TipoCambioResponse(
        baseCurrency: json["baseCurrency"],
        quoteCurrency: json["quoteCurrency"],
        bidRate: json["bidRate"]?.toDouble(),
        askRate: json["askRate"]?.toDouble(),
        validFrom: DateTime.parse(json["validFrom"]),
        validUntil: DateTime.parse(json["validUntil"]),
        operationType: json["operationType"],
    );

    Map<String, dynamic> toJson() => {
        "baseCurrency": baseCurrency,
        "quoteCurrency": quoteCurrency,
        "bidRate": bidRate,
        "askRate": askRate,
        "validFrom": validFrom.toIso8601String(),
        "validUntil": validUntil.toIso8601String(),
        "operationType": operationType,
    };
}
