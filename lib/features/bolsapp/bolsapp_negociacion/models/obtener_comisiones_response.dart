class GetComisionesResponse {
    final String codigo;
    final String operacion;
    final String moneda;
    final double factor;
    final double limiteMin;
    final double limiteMax;
    final double comisionSab;
    final double comisiones;
    final double importeTotal;

    GetComisionesResponse({
        required this.codigo,
        required this.operacion,
        required this.moneda,
        required this.factor,
        required this.limiteMin,
        required this.limiteMax,
        required this.comisionSab,
        required this.comisiones,
        required this.importeTotal,
    });

    factory GetComisionesResponse.fromJson(Map<String, dynamic> json) => GetComisionesResponse(
        codigo: json["codigo"],
        operacion: json["operacion"],
        moneda: json["moneda"],
        factor: json["factor"]?.toDouble(),
        limiteMin: json["limiteMin"],
        limiteMax: json["limiteMax"],
        comisionSab: json["comisionSab"]?.toDouble(),
        comisiones: json["comisiones"],
        importeTotal: json["importeTotal"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "codigo": codigo,
        "operacion": operacion,
        "moneda": moneda,
        "factor": factor,
        "limiteMin": limiteMin,
        "limiteMax": limiteMax,
        "comisionSab": comisionSab,
        "comisiones": comisiones,
        "importeTotal": importeTotal,
    };
}
